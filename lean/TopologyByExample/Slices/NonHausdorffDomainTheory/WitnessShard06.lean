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
private theorem fact0 : ¬(T1Space (sp56)) :=
  have _h2 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h3 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ Shared02.fact241 («conditional_rule.product-t1» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact1 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h6 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h7 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic56 _ _ _ Shared02.fact240 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact2 : ¬(T2Space (sp56)) :=
  have _h10 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h11 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ Shared02.fact242 («conditional_rule.product-t2» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact3 : ¬(CompactSpace (sp56)) :=
  have _h14 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h15 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact870 («conditional_rule.product-compact» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact4 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h18 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h19 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic57 _ _ _ Shared02.fact244 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact5 : ¬(BaireSpace (sp56)) :=
  have _h22 : Nonempty TopologyByExample.Telophase := inferInstance
  have _h23 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  propLogic80 _ _ _ _ _ _ _ Shared02.fact239 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.Telophase)) (Y := (TopologyByExample.JohnstoneDcpoSpace)))
private theorem fact6 : TopologyByExample.TDSpace (sp11) :=
  propLogic63 _ _ _ Shared01.fact119 Shared01.fact344 («conditional_rule.sum-t-d» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(T1Space (sp11)) :=
  propLogic41 _ _ _ Shared01.fact321 («conditional_rule.sum-t1» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic44 _ _ _ Shared01.fact134 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(T2Space (sp11)) :=
  propLogic44 _ _ _ Shared01.fact138 («conditional_rule.sum-t2» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : TopologyByExample.DSpace (sp11) :=
  propLogic63 _ _ _ Shared01.fact131 Shared01.fact312 («conditional_rule.sum-d-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic4 _ _ Shared01.fact136 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp66)))
private theorem fact12 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic63 _ _ _ fact11 Shared01.fact348 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic41 _ _ _ Shared01.fact343 («conditional_rule.sum-sober» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic44 _ _ _ Shared01.fact115 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic44 _ _ _ Shared01.fact135 («conditional_rule.sum-scott» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic44 _ _ _ Shared01.fact114 («conditional_rule.sum-b-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic44 _ _ _ Shared01.fact120 («conditional_rule.sum-c-space» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic41 _ _ _ Shared01.fact309 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(CompactSpace (sp11)) :=
  propLogic44 _ _ _ Shared01.fact124 («conditional_rule.sum-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic41 _ _ _ Shared01.fact324 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(PrespectralSpace (sp11)) :=
  propLogic44 _ _ _ Shared01.fact113 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic44 _ _ _ Shared01.fact121 («conditional_rule.sum-coherent» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic44 _ _ _ Shared01.fact132 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic44 _ _ _ Shared01.fact139 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact25 : ¬(Finite (sp11)) :=
  propLogic44 _ _ _ Shared01.fact133 («conditional_rule.sum-finite» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact26 : ¬(Countable (sp11)) :=
  propLogic44 _ _ _ Shared01.fact130 («conditional_rule.sum-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact27 : ¬(FirstCountableTopology (sp11)) :=
  propLogic41 _ _ _ Shared01.fact318 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact28 : ¬(SecondCountableTopology (sp11)) :=
  propLogic41 _ _ _ Shared01.fact341 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact29 : ¬(BaireSpace (sp11)) :=
  propLogic41 _ _ _ Shared01.fact293 («conditional_rule.sum-baire» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact30 : T0Space (sp11) :=
  propLogic63 _ _ _ Shared01.fact137 Shared01.fact346 («conditional_rule.sum-t0» (X := (sp66)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact31 : ¬(T1Space (sp33)) :=
  have h77 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h77
  have h78 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h78
  have _h76 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact32 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have h82 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h82
  have h83 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h83
  have _h81 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact33 : ¬(T2Space (sp33)) :=
  have h87 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h87
  have h88 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h88
  have _h86 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact34 : ¬(ZeroDimensionalSpace (sp33)) :=
  have h92 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h92
  have h93 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h93
  have _h91 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact35 : ¬(BaireSpace (sp33)) :=
  propLogic76 _ _ fact5 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact36 : TopologyByExample.TDSpace (sp50) :=
  propLogic11 _ _ _ Shared01.fact119 Shared03.fact319 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact37 : TopologyByExample.TDSpace (sp23) :=
  propLogic62 _ _ _ Shared03.fact206 fact36 («conditional_rule.sum-t-d» (X := (sp65)) (Y := (sp50)))
private theorem fact38 : ¬(T1Space (sp50)) :=
  have h104 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h104
  have h105 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h104
    exact (inferInstance))
  let : Nonempty Bool := h105
  have _h103 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h104
    let h_nonempty := h105
    exact (inferInstance))
  have _h106 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact320 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact39 : ¬(T1Space (sp23)) :=
  propLogic57 _ _ _ fact38 («conditional_rule.sum-t1» (X := (sp65)) (Y := (sp50)))
private theorem fact40 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have h112 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h112
  have h113 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h112
    exact (inferInstance))
  let : Nonempty Bool := h113
  have _h111 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h112
    let h_nonempty := h113
    exact (inferInstance))
  have _h114 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic48 _ _ _ Shared01.fact134 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact41 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic57 _ _ _ fact40 («conditional_rule.sum-kc-space» (X := (sp65)) (Y := (sp50)))
private theorem fact42 : ¬(T2Space (sp50)) :=
  have h120 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h120
  have h121 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h120
    exact (inferInstance))
  let : Nonempty Bool := h121
  have _h119 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h120
    let h_nonempty := h121
    exact (inferInstance))
  have _h122 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact138 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact43 : ¬(T2Space (sp23)) :=
  propLogic57 _ _ _ fact42 («conditional_rule.sum-t2» (X := (sp65)) (Y := (sp50)))
private theorem fact44 : ¬(TopologyByExample.DSpace (sp50)) :=
  have h128 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h128
  have h129 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h128
    exact (inferInstance))
  let : Nonempty Bool := h129
  have _h127 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h128
    let h_nonempty := h129
    exact (inferInstance))
  have _h130 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact310 («conditional_rule.product-d-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact45 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic57 _ _ _ fact44 («conditional_rule.sum-d-space» (X := (sp65)) (Y := (sp50)))
private theorem fact46 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  have h136 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h136
  have h137 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h136
    exact (inferInstance))
  let : Nonempty Bool := h137
  have _h135 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h136
    let h_nonempty := h137
    exact (inferInstance))
  have _h138 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic46 _ _ _ _ _ Shared03.fact317 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact47 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic57 _ _ _ fact46 («conditional_rule.sum-well-filtered» (X := (sp65)) (Y := (sp50)))
private theorem fact48 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  have h144 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h144
  have h145 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h144
    exact (inferInstance))
  let : Nonempty Bool := h145
  have _h143 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h144
    let h_nonempty := h145
    exact (inferInstance))
  have _h146 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact318 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact49 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic57 _ _ _ fact48 («conditional_rule.sum-sober» (X := (sp65)) (Y := (sp50)))
private theorem fact50 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic55 _ _ _ Shared03.fact186 («conditional_rule.sum-alexandrov» (X := (sp65)) (Y := (sp50)))
private theorem fact51 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact225 («conditional_rule.sum-scott» (X := (sp65)) (Y := (sp50)))
private theorem fact52 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact198 («conditional_rule.sum-b-space» (X := (sp65)) (Y := (sp50)))
private theorem fact53 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact207 («conditional_rule.sum-c-space» (X := (sp65)) (Y := (sp50)))
private theorem fact54 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic11 _ _ _ Shared01.fact128 Shared03.fact308 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact55 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic62 _ _ _ Shared03.fact210 fact54 («conditional_rule.sum-core-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact56 : ¬(CompactSpace (sp50)) :=
  have h164 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h164
  have h165 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h164
    exact (inferInstance))
  let : Nonempty Bool := h165
  have _h163 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h164
    let h_nonempty := h165
    exact (inferInstance))
  have _h166 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact124 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact57 : ¬(CompactSpace (sp23)) :=
  propLogic57 _ _ _ fact56 («conditional_rule.sum-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact58 : LocallyCompactSpace (sp50) :=
  propLogic11 _ _ _ Shared01.fact127 Shared03.fact307 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact59 : LocallyCompactSpace (sp23) :=
  propLogic62 _ _ _ Shared03.fact209 fact58 («conditional_rule.sum-locally-compact» (X := (sp65)) (Y := (sp50)))
private theorem fact60 : ¬(PrespectralSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact197 («conditional_rule.sum-compact-open-basis» (X := (sp65)) (Y := (sp50)))
private theorem fact61 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have h178 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h178
  have h179 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h178
    exact (inferInstance))
  let : Nonempty Bool := h179
  have _h177 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h178
    let h_nonempty := h179
    exact (inferInstance))
  have _h180 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic59 _ _ _ _ _ Shared01.fact121 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact62 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic57 _ _ _ fact61 («conditional_rule.sum-coherent» (X := (sp65)) (Y := (sp50)))
private theorem fact63 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact224 («conditional_rule.sum-noetherian» (X := (sp65)) (Y := (sp50)))
private theorem fact64 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic55 _ _ _ Shared03.fact196 («conditional_rule.sum-zero-dimensional» (X := (sp65)) (Y := (sp50)))
private theorem fact65 : ¬(Finite (sp23)) :=
  propLogic55 _ _ _ Shared03.fact219 («conditional_rule.sum-finite» (X := (sp65)) (Y := (sp50)))
private theorem fact66 : ¬(Countable (sp23)) :=
  propLogic55 _ _ _ Shared03.fact214 («conditional_rule.sum-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact67 : ¬(FirstCountableTopology (sp23)) :=
  propLogic55 _ _ _ Shared03.fact223 («conditional_rule.sum-first-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact68 : ¬(SecondCountableTopology (sp23)) :=
  propLogic55 _ _ _ Shared03.fact227 («conditional_rule.sum-second-countable» (X := (sp65)) (Y := (sp50)))
private theorem fact69 : ¬(BaireSpace (sp50)) :=
  have h198 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h198
  have h199 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h198
    exact (inferInstance))
  let : Nonempty Bool := h199
  have _h197 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h198
    let h_nonempty := h199
    exact (inferInstance))
  have _h200 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic79 _ _ _ _ _ _ _ Shared03.fact301 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact70 : ¬(BaireSpace (sp23)) :=
  propLogic57 _ _ _ fact69 («conditional_rule.sum-baire» (X := (sp65)) (Y := (sp50)))
private theorem fact71 : T0Space (sp50) :=
  propLogic11 _ _ _ Shared01.fact137 Shared03.fact316 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact72 : T0Space (sp23) :=
  propLogic62 _ _ _ Shared03.fact230 fact71 («conditional_rule.sum-t0» (X := (sp65)) (Y := (sp50)))
private theorem fact73 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic66 _ _ _ Shared03.fact907 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact74 : ¬(T1Space (sp19)) :=
  propLogic66 _ _ _ Shared03.fact910 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact75 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have h214 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h214
  have h215 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h214
    exact (inferInstance))
  let : Nonempty Bool := h215
  have _h213 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h214
    let h_nonempty := h215
    exact (inferInstance))
  have _h216 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic56 _ _ _ Shared03.fact16 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact76 : ¬(TopologyByExample.KCSpace (sp19)) :=
  propLogic65 _ _ _ fact75 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact77 : ¬(T2Space (sp43)) :=
  have h222 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h222
  have h223 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h222
    exact (inferInstance))
  let : Nonempty Bool := h223
  have _h221 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h222
    let h_nonempty := h223
    exact (inferInstance))
  have _h224 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic57 _ _ _ Shared03.fact23 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact78 : ¬(T2Space (sp19)) :=
  propLogic65 _ _ _ fact77 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact79 : TopologyByExample.DSpace (sp43) :=
  propLogic25 _ _ _ Shared01.fact131 Shared03.fact13 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact80 : TopologyByExample.DSpace (sp19) :=
  propLogic64 _ _ _ Shared03.fact900 fact79 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact81 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  have h234 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h234
  have h235 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h234
    exact (inferInstance))
  let : Nonempty Bool := h235
  have _h233 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h234
    let h_nonempty := h235
    exact (inferInstance))
  have _h236 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic81 _ _ _ _ _ Shared03.fact15 («conditional_rule.product-well-filtered-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact82 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic65 _ _ _ fact81 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact83 : ¬(TopologyByExample.SoberSpace (sp43)) :=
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
  have _h244 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic57 _ _ _ Shared03.fact20 («conditional_rule.product-sober» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact84 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic65 _ _ _ fact83 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact85 : ¬(AlexandrovDiscrete (sp43)) :=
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
  have _h252 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic57 _ _ _ Shared03.fact1 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact86 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic65 _ _ _ fact85 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact87 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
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
  have _h260 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic81 _ _ _ _ _ Shared03.fact18 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact88 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic65 _ _ _ fact87 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact89 : ¬(TopologyByExample.BSpace (sp43)) :=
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
  have _h268 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic57 _ _ _ Shared03.fact3 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact90 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic65 _ _ _ fact89 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact91 : ¬(TopologyByExample.CSpace (sp43)) :=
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
  have _h276 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic57 _ _ _ Shared03.fact2 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact92 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic65 _ _ _ fact91 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact93 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic25 _ _ _ Shared01.fact128 Shared03.fact10 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact94 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic64 _ _ _ Shared02.fact557 fact93 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact95 : ¬(CompactSpace (sp43)) :=
  have h286 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h286
  have h287 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h286
    exact (inferInstance))
  let : Nonempty Bool := h287
  have _h285 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h286
    let h_nonempty := h287
    exact (inferInstance))
  have _h288 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic55 _ _ _ Shared01.fact124 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact96 : ¬(CompactSpace (sp19)) :=
  propLogic65 _ _ _ fact95 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact97 : LocallyCompactSpace (sp43) :=
  propLogic25 _ _ _ Shared01.fact127 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : LocallyCompactSpace (sp19) :=
  propLogic64 _ _ _ Shared03.fact892 fact97 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact99 : ¬(PrespectralSpace (sp43)) :=
  have h298 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h298
  have h299 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h298
    exact (inferInstance))
  let : Nonempty Bool := h299
  have _h297 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h298
    let h_nonempty := h299
    exact (inferInstance))
  have _h300 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic55 _ _ _ Shared01.fact113 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact100 : ¬(PrespectralSpace (sp19)) :=
  propLogic65 _ _ _ fact99 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact101 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have h306 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h306
  have h307 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h306
    exact (inferInstance))
  let : Nonempty Bool := h307
  have _h305 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h306
    let h_nonempty := h307
    exact (inferInstance))
  have _h308 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic60 _ _ _ _ _ Shared01.fact121 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact102 : ¬(TopologyByExample.CoherentSpace (sp19)) :=
  propLogic65 _ _ _ fact101 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact103 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have h314 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h314
  have h315 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h314
    exact (inferInstance))
  let : Nonempty Bool := h315
  have _h313 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h314
    let h_nonempty := h315
    exact (inferInstance))
  have _h316 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic55 _ _ _ Shared01.fact132 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact104 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic65 _ _ _ fact103 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact105 : ¬(ZeroDimensionalSpace (sp43)) :=
  have h322 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h322
  have h323 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h322
    exact (inferInstance))
  let : Nonempty Bool := h323
  have _h321 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h322
    let h_nonempty := h323
    exact (inferInstance))
  have _h324 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic57 _ _ _ Shared03.fact25 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact106 : ¬(ZeroDimensionalSpace (sp19)) :=
  propLogic65 _ _ _ fact105 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact107 : ¬(Finite (sp43)) :=
  have h330 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h330
  have h331 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h330
    exact (inferInstance))
  let : Nonempty Bool := h331
  have _h329 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h330
    let h_nonempty := h331
    exact (inferInstance))
  have _h332 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic57 _ _ _ Shared03.fact14 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact108 : ¬(Finite (sp19)) :=
  propLogic65 _ _ _ fact107 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact109 : ¬(Countable (sp43)) :=
  have h338 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h338
  have h339 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h338
    exact (inferInstance))
  let : Nonempty Bool := h339
  have _h337 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h338
    let h_nonempty := h339
    exact (inferInstance))
  have _h340 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic55 _ _ _ Shared01.fact130 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact110 : ¬(Countable (sp19)) :=
  propLogic65 _ _ _ fact109 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact111 : ¬(FirstCountableTopology (sp43)) :=
  have h346 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h346
  have h347 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h346
    exact (inferInstance))
  let : Nonempty Bool := h347
  have _h345 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h346
    let h_nonempty := h347
    exact (inferInstance))
  propLogic30 _ _ Shared03.fact0 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact112 : ¬(FirstCountableTopology (sp19)) :=
  propLogic65 _ _ _ fact111 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact113 : ¬(SecondCountableTopology (sp43)) :=
  have h353 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h353
  have h354 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h353
    exact (inferInstance))
  let : Nonempty Bool := h354
  have _h352 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h353
    let h_nonempty := h354
    exact (inferInstance))
  propLogic30 _ _ Shared03.fact19 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact114 : ¬(SecondCountableTopology (sp19)) :=
  propLogic65 _ _ _ fact113 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact115 : ¬(BaireSpace (sp43)) :=
  have h360 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h360
  have h361 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h360
    exact (inferInstance))
  let : Nonempty Bool := h361
  have _h359 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h360
    let h_nonempty := h361
    exact (inferInstance))
  have _h362 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  propLogic80 _ _ _ _ _ _ _ Shared03.fact4 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact116 : ¬(BaireSpace (sp19)) :=
  propLogic65 _ _ _ fact115 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact117 : T0Space (sp43) :=
  propLogic25 _ _ _ Shared01.fact137 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact118 : T0Space (sp19) :=
  propLogic64 _ _ _ Shared03.fact899 fact117 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact119 : TopologyByExample.TDSpace (sp43) :=
  propLogic25 _ _ _ Shared01.fact119 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact120 : T1Space (sp43) :=
  propLogic25 _ _ _ Shared01.fact118 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp66)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact122 : T1Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact123 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact124 : TopologyByExample.TDSpace (sp61) :=
  propLogic63 _ _ _ Shared00.fact27 fact123 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact125 : T1Space (sp61) :=
  propLogic63 _ _ _ Shared00.fact23 fact122 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact126 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact127 : TopologyByExample.KCSpace (sp61) :=
  propLogic63 _ _ _ Shared00.fact13 fact126 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact128 : T2Space (sp61) :=
  propLogic63 _ _ _ Shared00.fact12 fact121 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact129 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact130 : TopologyByExample.DSpace (sp61) :=
  propLogic63 _ _ _ Shared00.fact24 fact129 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact131 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact126 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact132 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic63 _ _ _ Shared00.fact29 fact131 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact133 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact121 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact134 : TopologyByExample.SoberSpace (sp61) :=
  propLogic63 _ _ _ Shared00.fact21 fact133 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact135 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic44 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact136 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic44 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact137 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic44 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact138 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic44 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact139 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic44 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact140 : ¬(CompactSpace (sp61)) :=
  propLogic44 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact141 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic44 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact142 : ¬(PrespectralSpace (sp61)) :=
  propLogic44 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact143 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact126 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact144 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic63 _ _ _ Shared00.fact14 fact143 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact145 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic44 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact146 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact147 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact146 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact148 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact147 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact149 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact148 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact150 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic41 _ _ _ fact149 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact151 : ¬(Finite (sp61)) :=
  propLogic44 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact152 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact153 : Countable (sp61) :=
  propLogic63 _ _ _ Shared00.fact3 fact152 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact154 : ¬(FirstCountableTopology (sp61)) :=
  propLogic44 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact155 : ¬(SecondCountableTopology (sp61)) :=
  propLogic44 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact156 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact157 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic50 _ _ _ _ fact152 fact122 fact156 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
private theorem fact158 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h441 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic0 _ _ fact157 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact159 : ¬(BaireSpace (sp61)) :=
  propLogic41 _ _ _ fact158 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : T0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact122 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact161 : T0Space (sp61) :=
  propLogic63 _ _ _ Shared00.fact10 fact160 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact162 : ¬(AlexandrovDiscrete (sp50)) :=
  have h450 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h450
  have h451 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h450
    exact (inferInstance))
  let : Nonempty Bool := h451
  have _h449 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h450
    let h_nonempty := h451
    exact (inferInstance))
  have _h452 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact115 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact163 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have h456 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h456
  have h457 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h456
    exact (inferInstance))
  let : Nonempty Bool := h457
  have _h455 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h456
    let h_nonempty := h457
    exact (inferInstance))
  have _h458 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared01.fact135 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact164 : ¬(TopologyByExample.BSpace (sp50)) :=
  have h462 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h462
  have h463 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h462
    exact (inferInstance))
  let : Nonempty Bool := h463
  have _h461 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h462
    let h_nonempty := h463
    exact (inferInstance))
  have _h464 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact114 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact165 : ¬(TopologyByExample.CSpace (sp50)) :=
  have h468 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h468
  have h469 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h468
    exact (inferInstance))
  let : Nonempty Bool := h469
  have _h467 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h468
    let h_nonempty := h469
    exact (inferInstance))
  have _h470 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact120 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact166 : ¬(PrespectralSpace (sp50)) :=
  have h474 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h474
  have h475 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h474
    exact (inferInstance))
  let : Nonempty Bool := h475
  have _h473 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h474
    let h_nonempty := h475
    exact (inferInstance))
  have _h476 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact113 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact167 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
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
  have _h482 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact132 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact168 : ¬(ZeroDimensionalSpace (sp50)) :=
  have h486 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h486
  have h487 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h486
    exact (inferInstance))
  let : Nonempty Bool := h487
  have _h485 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h486
    let h_nonempty := h487
    exact (inferInstance))
  have _h488 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact139 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact169 : ¬(Finite (sp50)) :=
  have h492 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h492
  have h493 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h492
    exact (inferInstance))
  let : Nonempty Bool := h493
  have _h491 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h492
    let h_nonempty := h493
    exact (inferInstance))
  have _h494 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact133 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact170 : ¬(Countable (sp50)) :=
  have h498 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h498
  have h499 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h498
    exact (inferInstance))
  let : Nonempty Bool := h499
  have _h497 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h498
    let h_nonempty := h499
    exact (inferInstance))
  have _h500 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact130 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact171 : FirstCountableTopology (sp66) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact172 : FirstCountableTopology (sp50) :=
  propLogic11 _ _ _ fact171 Shared03.fact312 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact173 : SecondCountableTopology (sp66) :=
  have h507 : Finite Bool := inferInstance
  let : Finite Bool := h507
  have h508 : Countable Bool := (by
    let I := Bool
    let h_finite := h507
    exact (inferInstance))
  let : Countable Bool := h508
  (by
    let I := Bool
    let h_finite := h507
    let h_countable := h508
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact174 : SecondCountableTopology (sp50) :=
  propLogic11 _ _ _ fact173 Shared03.fact315 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact175 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact604 («conditional_rule.sum-t-d» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact176 : ¬(T1Space (sp32)) :=
  propLogic65 _ _ _ Shared01.fact607 («conditional_rule.sum-t1» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact177 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic66 _ _ _ Shared01.fact134 («conditional_rule.sum-kc-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact178 : ¬(T2Space (sp32)) :=
  propLogic66 _ _ _ Shared01.fact138 («conditional_rule.sum-t2» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact179 : TopologyByExample.DSpace (sp32) :=
  propLogic64 _ _ _ Shared01.fact131 Shared01.fact596 («conditional_rule.sum-d-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact180 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact609 («conditional_rule.sum-well-filtered» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact181 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact603 («conditional_rule.sum-sober» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact182 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic66 _ _ _ Shared01.fact115 («conditional_rule.sum-alexandrov» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact183 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic66 _ _ _ Shared01.fact135 («conditional_rule.sum-scott» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact184 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic66 _ _ _ Shared01.fact114 («conditional_rule.sum-b-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact185 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic66 _ _ _ Shared01.fact120 («conditional_rule.sum-c-space» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact186 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic64 _ _ _ Shared01.fact128 Shared01.fact594 («conditional_rule.sum-core-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact187 : ¬(CompactSpace (sp32)) :=
  propLogic66 _ _ _ Shared01.fact124 («conditional_rule.sum-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact188 : LocallyCompactSpace (sp32) :=
  propLogic64 _ _ _ Shared01.fact127 Shared01.fact600 («conditional_rule.sum-locally-compact» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact189 : ¬(PrespectralSpace (sp32)) :=
  propLogic66 _ _ _ Shared01.fact113 («conditional_rule.sum-compact-open-basis» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact190 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic66 _ _ _ Shared01.fact121 («conditional_rule.sum-coherent» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact191 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic66 _ _ _ Shared01.fact132 («conditional_rule.sum-noetherian» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact192 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic66 _ _ _ Shared01.fact139 («conditional_rule.sum-zero-dimensional» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact193 : ¬(Finite (sp32)) :=
  propLogic66 _ _ _ Shared01.fact133 («conditional_rule.sum-finite» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact194 : ¬(Countable (sp32)) :=
  propLogic66 _ _ _ Shared01.fact130 («conditional_rule.sum-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact195 : FirstCountableTopology (sp32) :=
  propLogic64 _ _ _ fact171 Shared01.fact598 («conditional_rule.sum-first-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact196 : SecondCountableTopology (sp32) :=
  propLogic64 _ _ _ fact173 Shared01.fact602 («conditional_rule.sum-second-countable» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact197 : ¬(BaireSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact588 («conditional_rule.sum-baire» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact198 : T0Space (sp32) :=
  propLogic64 _ _ _ Shared01.fact137 Shared01.fact605 («conditional_rule.sum-t0» (X := (sp66)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact199 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic66 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact200 : ¬(T1Space (sp6)) :=
  propLogic66 _ _ _ Shared01.fact606 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact201 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic66 _ _ _ Shared01.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact202 : ¬(T2Space (sp6)) :=
  propLogic66 _ _ _ Shared01.fact743 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact203 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact505 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact204 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic65 _ _ _ fact203 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact205 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact530 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact206 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic65 _ _ _ fact205 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact207 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact522 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact208 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic65 _ _ _ fact207 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact209 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic66 _ _ _ Shared03.fact554 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact210 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact515 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact211 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic65 _ _ _ fact210 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact212 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact488 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact213 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic65 _ _ _ fact212 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact214 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact491 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact215 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic65 _ _ _ fact214 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact216 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic64 _ _ _ Shared03.fact162 Shared01.fact501 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact217 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic64 _ _ _ Shared03.fact581 fact216 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact218 : ¬(CompactSpace (sp26)) :=
  propLogic66 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact219 : ¬(CompactSpace (sp6)) :=
  propLogic65 _ _ _ fact218 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact220 : LocallyCompactSpace (sp26) :=
  propLogic64 _ _ _ Shared03.fact161 Shared01.fact512 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact221 : LocallyCompactSpace (sp6) :=
  propLogic64 _ _ _ Shared03.fact562 fact220 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact222 : PrespectralSpace (sp26) :=
  propLogic64 _ _ _ Shared03.fact159 Shared01.fact497 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact223 : PrespectralSpace (sp6) :=
  propLogic64 _ _ _ Shared03.fact577 fact222 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact224 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact492 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact225 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic65 _ _ _ fact224 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact226 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic66 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact227 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic65 _ _ _ fact226 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact228 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic66 _ _ _ Shared01.fact747 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact229 : ¬(Finite (sp6)) :=
  propLogic66 _ _ _ Shared01.fact725 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact230 : ¬(Countable (sp26)) :=
  propLogic65 _ _ _ Shared01.fact503 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact231 : ¬(Countable (sp6)) :=
  propLogic65 _ _ _ fact230 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact232 : FirstCountableTopology (sp26) :=
  propLogic64 _ _ _ Shared03.fact166 Shared01.fact509 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact233 : FirstCountableTopology (sp6) :=
  propLogic64 _ _ _ Shared03.fact594 fact232 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact234 : SecondCountableTopology (sp26) :=
  propLogic64 _ _ _ Shared03.fact176 Shared01.fact518 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact235 : SecondCountableTopology (sp6) :=
  propLogic64 _ _ _ Shared03.fact593 fact234 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact236 : ¬(BaireSpace (sp26)) :=
  propLogic65 _ _ _ Shared01.fact490 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact237 : ¬(BaireSpace (sp6)) :=
  propLogic65 _ _ _ fact236 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact238 : T0Space (sp26) :=
  propLogic64 _ _ _ Shared03.fact179 Shared01.fact525 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact239 : T0Space (sp6) :=
  propLogic64 _ _ _ Shared03.fact552 fact238 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact240 : TopologyByExample.TDSpace (sp26) :=
  propLogic64 _ _ _ Shared03.fact180 Shared01.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact241 : ¬(T1Space (sp26)) :=
  propLogic66 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact242 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic66 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact243 : ¬(T2Space (sp26)) :=
  propLogic66 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact244 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic65 _ _ _ Shared01.fact487 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact245 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic66 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact246 : ¬(Finite (sp26)) :=
  propLogic66 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact247 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact604 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact248 : ¬(T1Space (sp9)) :=
  propLogic44 _ _ _ Shared01.fact607 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact249 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact599 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact250 : ¬(T2Space (sp9)) :=
  propLogic44 _ _ _ Shared01.fact608 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact251 : TopologyByExample.DSpace (sp49) :=
  propLogic25 _ _ _ Shared03.fact164 Shared03.fact671 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact252 : TopologyByExample.DSpace (sp9) :=
  propLogic63 _ _ _ Shared01.fact596 fact251 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact253 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact609 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact254 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact603 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact255 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic44 _ _ _ Shared01.fact586 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact256 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact601 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact257 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact587 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact258 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact589 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact259 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic25 _ _ _ Shared03.fact162 Shared03.fact667 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact260 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic63 _ _ _ Shared01.fact594 fact259 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact261 : ¬(CompactSpace (sp49)) :=
  have _h684 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h685 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact158 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact262 : ¬(CompactSpace (sp9)) :=
  propLogic41 _ _ _ fact261 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact263 : LocallyCompactSpace (sp49) :=
  propLogic25 _ _ _ Shared03.fact161 Shared03.fact666 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact264 : LocallyCompactSpace (sp9) :=
  propLogic63 _ _ _ Shared01.fact600 fact263 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact265 : PrespectralSpace (sp49) :=
  propLogic25 _ _ _ Shared03.fact159 Shared03.fact664 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact266 : PrespectralSpace (sp9) :=
  propLogic63 _ _ _ Shared01.fact593 fact265 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact267 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h698 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h699 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic54 _ _ _ _ _ Shared03.fact395 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact268 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic41 _ _ _ fact267 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact269 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h704 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h705 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact681 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact270 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic41 _ _ _ fact269 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact271 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact610 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact272 : ¬(Finite (sp9)) :=
  propLogic44 _ _ _ Shared01.fact597 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact273 : ¬(Countable (sp49)) :=
  have _h714 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h715 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact669 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact274 : ¬(Countable (sp9)) :=
  propLogic41 _ _ _ fact273 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact275 : FirstCountableTopology (sp49) :=
  propLogic25 _ _ _ Shared03.fact166 Shared03.fact676 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact276 : FirstCountableTopology (sp9) :=
  propLogic63 _ _ _ Shared01.fact598 fact275 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact277 : SecondCountableTopology (sp49) :=
  propLogic25 _ _ _ Shared03.fact176 Shared03.fact675 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact278 : SecondCountableTopology (sp9) :=
  propLogic63 _ _ _ Shared01.fact602 fact277 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact279 : ¬(BaireSpace (sp9)) :=
  propLogic44 _ _ _ Shared01.fact588 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact280 : T0Space (sp49) :=
  propLogic25 _ _ _ Shared03.fact179 Shared03.fact450 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact281 : T0Space (sp9) :=
  propLogic63 _ _ _ Shared01.fact605 fact280 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp49)))
private theorem fact282 : TopologyByExample.TDSpace (sp36) :=
  propLogic64 _ _ _ Shared03.fact180 Shared03.fact688 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact283 : ¬(T1Space (sp36)) :=
  propLogic66 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact284 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic66 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact285 : ¬(T2Space (sp36)) :=
  propLogic66 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact286 : TopologyByExample.DSpace (sp36) :=
  propLogic64 _ _ _ Shared03.fact164 Shared03.fact672 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact287 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic65 _ _ _ Shared03.fact693 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact288 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic65 _ _ _ Shared03.fact686 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact289 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic65 _ _ _ Shared03.fact654 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact290 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic65 _ _ _ Shared03.fact684 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact291 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic65 _ _ _ Shared03.fact657 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact292 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic65 _ _ _ Shared03.fact659 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact293 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic64 _ _ _ Shared03.fact162 Shared03.fact668 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact294 : ¬(CompactSpace (sp36)) :=
  propLogic66 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact295 : LocallyCompactSpace (sp36) :=
  propLogic64 _ _ _ Shared03.fact161 Shared03.fact680 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact296 : PrespectralSpace (sp36) :=
  propLogic64 _ _ _ Shared03.fact159 Shared03.fact665 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact297 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic65 _ _ _ Shared03.fact660 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact298 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic66 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact299 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic66 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact300 : ¬(Finite (sp36)) :=
  propLogic66 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact301 : ¬(Countable (sp36)) :=
  propLogic65 _ _ _ Shared03.fact670 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact302 : FirstCountableTopology (sp36) :=
  propLogic64 _ _ _ Shared03.fact166 Shared03.fact677 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact303 : SecondCountableTopology (sp36) :=
  propLogic64 _ _ _ Shared03.fact176 Shared03.fact685 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact304 : ¬(BaireSpace (sp36)) :=
  propLogic65 _ _ _ Shared03.fact658 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact305 : T0Space (sp36) :=
  propLogic64 _ _ _ Shared03.fact179 Shared03.fact689 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact306 : T2Space TopologyByExample.KTopology := TopologyByExample.KTopology.instT2Space
private theorem fact307 : T1Space TopologyByExample.KTopology :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KTopology)))
private theorem fact308 : TopologyByExample.TDSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact307 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact309 : TopologyByExample.TDSpace (sp59) :=
  propLogic63 _ _ _ fact308 Shared03.fact319 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact310 : ¬(T1Space (sp59)) :=
  propLogic41 _ _ _ Shared03.fact320 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact311 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact313 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact312 : ¬(T2Space (sp59)) :=
  propLogic41 _ _ _ Shared03.fact321 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact313 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact310 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact314 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact317 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact315 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact318 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact316 : ¬(LocallyConnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_locallyConnectedSpace
private theorem fact317 : ¬(LocallyPathConnectedSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact316 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (TopologyByExample.KTopology)))
private theorem fact318 : ¬(AlexandrovDiscrete TopologyByExample.KTopology) :=
  propLogic0 _ _ fact317 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact319 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic44 _ _ _ fact318 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact320 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology) :=
  propLogic10 _ _ _ fact308 fact318 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic44 _ _ _ fact320 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact322 : ¬(RegularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_regularSpace
private theorem fact323 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic15 _ _ _ fact306 fact322 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact324 : ¬(LocallyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact323 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact325 : ¬(TopologyByExample.CSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact326 : ¬(TopologyByExample.BSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact325 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact327 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic44 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact328 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic44 _ _ _ fact325 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact329 : TopologyByExample.SoberSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KTopology)))
private theorem fact330 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology) :=
  propLogic9 _ _ _ fact329 fact324 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact331 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic44 _ _ _ fact330 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact332 : ¬(TopologyByExample.PseudocompactSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_pseudocompactSpace
private theorem fact333 : ¬(CountablyCompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact332 (fun _ ↦ «conditional_rule.countably-compact-implies-pseudocompact» (X := (TopologyByExample.KTopology)))
private theorem fact334 : ¬(CompactSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact333 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KTopology)))
private theorem fact335 : ¬(CompactSpace (sp59)) :=
  propLogic44 _ _ _ fact334 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact336 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic44 _ _ _ fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact337 : ¬(PrespectralSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact324 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact338 : ¬(PrespectralSpace (sp59)) :=
  propLogic44 _ _ _ fact337 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact339 : TopologyByExample.KCSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact306 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KTopology)))
private theorem fact340 : TopologyByExample.CoherentSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact339 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact341 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic63 _ _ _ fact340 Shared03.fact304 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact342 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact334 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KTopology)))
private theorem fact343 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic44 _ _ _ fact342 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact344 : ¬(CompletelyRegularSpace TopologyByExample.KTopology) :=
  propLogic0 _ _ fact322 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KTopology)))
private theorem fact345 : ¬(ZeroDimensionalSpace TopologyByExample.KTopology) :=
  propLogic1 _ _ fact344 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KTopology)))
private theorem fact346 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic44 _ _ _ fact345 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact347 : PreconnectedSpace TopologyByExample.KTopology := TopologyByExample.KTopology.preconnectedSpace
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact348 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := by
  have h857 : (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) → (PreconnectedSpace TopologyByExample.KTopology) → (LocallyConnectedSpace TopologyByExample.KTopology) := by
    clear * - 
    let X : Type _ := TopologyByExample.KTopology
    intro h1 h2
    let : PreconnectedSpace TopologyByExample.KTopology := h2
    first
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := h1) : LocallyConnectedSpace TopologyByExample.KTopology)
    | exact («conditional_rule.linearly-orderable-connected-implies-locally-connected» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : LocallyConnectedSpace TopologyByExample.KTopology)
  have h856 : ¬(∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) := propLogic39 (PreconnectedSpace TopologyByExample.KTopology) (∃ o : LinearOrder TopologyByExample.KTopology, @OrderTopology TopologyByExample.KTopology _ o.toPreorder) (LocallyConnectedSpace TopologyByExample.KTopology) fact347 fact316 h857
  exact h856
private theorem fact349 : ¬(Finite TopologyByExample.KTopology) :=
  propLogic14 _ _ _ fact307 fact348 (fun _ _ ↦ «conditional_rule.finite-t1-implies-linearly-orderable» (X := (TopologyByExample.KTopology)))
private theorem fact350 : ¬(Finite (sp59)) :=
  propLogic44 _ _ _ fact349 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact351 : ¬(TopologyByExample.TotallyPathDisconnectedSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_totallyPathDisconnectedSpace
private theorem fact352 : ¬(Countable TopologyByExample.KTopology) :=
  propLogic20 _ _ _ fact307 fact351 (fun _ _ ↦ «conditional_rule.countable-t1-implies-totally-path-disconnected» (X := (TopologyByExample.KTopology)))
private theorem fact353 : ¬(Countable (sp59)) :=
  propLogic44 _ _ _ fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact354 : SecondCountableTopology TopologyByExample.KTopology := TopologyByExample.KTopology.instSecondCountableTopology
private theorem fact355 : FirstCountableTopology TopologyByExample.KTopology :=
  propLogic3 _ _ fact354 (fun _ ↦ «conditional_rule.second-countable-implies-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact356 : FirstCountableTopology (sp59) :=
  propLogic63 _ _ _ fact355 Shared03.fact312 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact357 : SecondCountableTopology (sp59) :=
  propLogic63 _ _ _ fact354 Shared03.fact315 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact358 : ¬(BaireSpace (sp59)) :=
  propLogic41 _ _ _ Shared03.fact301 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact359 : T0Space TopologyByExample.KTopology :=
  propLogic3 _ _ fact307 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KTopology)))
private theorem fact360 : T0Space (sp59) :=
  propLogic63 _ _ _ fact359 Shared03.fact316 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact361 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic65 _ _ _ Shared01.fact604 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact362 : ¬(T1Space (sp41)) :=
  propLogic65 _ _ _ Shared01.fact607 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact363 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic65 _ _ _ Shared01.fact599 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact364 : ¬(T2Space (sp41)) :=
  propLogic65 _ _ _ Shared01.fact608 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact365 : TopologyByExample.DSpace TopologyByExample.KTopology :=
  propLogic3 _ _ fact307 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact366 : TopologyByExample.DSpace (sp41) :=
  propLogic64 _ _ _ fact365 Shared01.fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact367 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic65 _ _ _ Shared01.fact609 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact368 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic65 _ _ _ Shared01.fact603 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact369 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic66 _ _ _ fact318 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact370 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic66 _ _ _ fact320 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact371 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic66 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact372 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic66 _ _ _ fact325 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact373 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic66 _ _ _ fact330 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact374 : ¬(CompactSpace (sp41)) :=
  propLogic66 _ _ _ fact334 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact375 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic66 _ _ _ fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact376 : ¬(PrespectralSpace (sp41)) :=
  propLogic66 _ _ _ fact337 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact377 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic64 _ _ _ fact340 Shared01.fact591 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact378 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic66 _ _ _ fact342 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact379 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic66 _ _ _ fact345 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact380 : ¬(Finite (sp41)) :=
  propLogic66 _ _ _ fact349 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact381 : ¬(Countable (sp41)) :=
  propLogic66 _ _ _ fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact382 : FirstCountableTopology (sp41) :=
  propLogic64 _ _ _ fact355 Shared01.fact598 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact383 : SecondCountableTopology (sp41) :=
  propLogic64 _ _ _ fact354 Shared01.fact602 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact384 : ¬(BaireSpace (sp41)) :=
  propLogic65 _ _ _ Shared01.fact588 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact385 : T0Space (sp41) :=
  propLogic64 _ _ _ fact359 Shared01.fact605 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact386 : TopologyByExample.TDSpace (sp46) :=
  propLogic63 _ _ _ fact308 Shared03.fact366 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact387 : ¬(T1Space (sp46)) :=
  propLogic41 _ _ _ Shared03.fact369 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact388 : ¬(TopologyByExample.KCSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact359 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact389 : ¬(T2Space (sp46)) :=
  propLogic41 _ _ _ Shared03.fact370 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact390 : TopologyByExample.DSpace (sp46) :=
  propLogic63 _ _ _ fact365 Shared03.fact351 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact391 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact371 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact392 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact365 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact393 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic44 _ _ _ fact318 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact394 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic44 _ _ _ fact320 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact395 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic44 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact396 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic44 _ _ _ fact325 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact397 : ¬(TopologyByExample.CoreCompactSpace (sp46)) :=
  propLogic44 _ _ _ fact330 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact398 : ¬(CompactSpace (sp46)) :=
  propLogic44 _ _ _ fact334 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact399 : ¬(LocallyCompactSpace (sp46)) :=
  propLogic44 _ _ _ fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact400 : ¬(PrespectralSpace (sp46)) :=
  propLogic44 _ _ _ fact337 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact401 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic63 _ _ _ fact340 Shared03.fact344 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact402 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic44 _ _ _ fact342 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact403 : ¬(ZeroDimensionalSpace (sp46)) :=
  propLogic44 _ _ _ fact345 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact404 : ¬(Finite (sp46)) :=
  propLogic44 _ _ _ fact349 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact405 : ¬(Countable (sp46)) :=
  propLogic44 _ _ _ fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact406 : FirstCountableTopology (sp46) :=
  propLogic63 _ _ _ fact355 Shared03.fact358 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact407 : SecondCountableTopology (sp46) :=
  propLogic63 _ _ _ fact354 Shared03.fact364 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact408 : ¬(BaireSpace (sp46)) :=
  propLogic41 _ _ _ Shared03.fact340 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact409 : T0Space (sp46) :=
  propLogic63 _ _ _ fact359 Shared03.fact368 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact410 : TopologyByExample.TDSpace (sp64) :=
  propLogic62 _ _ _ fact308 Shared03.fact361 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact411 : T1Space (sp64) :=
  propLogic62 _ _ _ fact307 Shared03.fact329 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact412 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic57 _ _ _ Shared02.fact510 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact413 : ¬(T2Space (sp64)) :=
  propLogic57 _ _ _ Shared02.fact523 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact414 : TopologyByExample.DSpace (sp64) :=
  propLogic62 _ _ _ fact365 Shared03.fact330 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact415 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact331 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact416 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact332 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact417 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic57 _ _ _ Shared03.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact418 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact419 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact334 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact420 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact333 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact421 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic55 _ _ _ fact330 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact422 : ¬(CompactSpace (sp64)) :=
  propLogic55 _ _ _ fact334 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact423 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic55 _ _ _ fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact424 : ¬(PrespectralSpace (sp64)) :=
  propLogic55 _ _ _ fact337 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact425 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic62 _ _ _ fact340 Shared03.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact426 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic55 _ _ _ fact342 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact427 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic57 _ _ _ Shared02.fact527 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact428 : ¬(Finite (sp64)) :=
  propLogic57 _ _ _ Shared03.fact354 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact429 : ¬(Countable (sp64)) :=
  propLogic55 _ _ _ fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact430 : FirstCountableTopology (sp64) :=
  propLogic62 _ _ _ fact355 Shared03.fact357 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact431 : SecondCountableTopology (sp64) :=
  propLogic62 _ _ _ fact354 Shared03.fact356 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact432 : ¬(BaireSpace (sp64)) :=
  propLogic57 _ _ _ Shared03.fact339 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact433 : T0Space (sp64) :=
  propLogic62 _ _ _ fact359 Shared03.fact367 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact434 : TopologyByExample.TDSpace (sp38) :=
  propLogic71 _ _ fact309 («conditional_rule.open-extension-t-d» (X := (sp59)))
private theorem fact435 : ¬(T1Space (sp38)) :=
  have h1026 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h1026
  have _h1025 : Nonempty (sp59) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact436 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have h1030 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h1030
  have _h1029 : Nonempty (sp59) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact437 : ¬(T2Space (sp38)) :=
  have h1034 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h1034
  have _h1033 : Nonempty (sp59) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact438 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic76 _ _ fact313 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact439 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic76 _ _ fact314 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact440 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic76 _ _ fact315 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact441 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic76 _ _ fact319 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact442 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic76 _ _ fact321 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact443 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic76 _ _ fact327 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact444 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic76 _ _ fact328 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact445 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic76 _ _ fact331 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact446 : CompactSpace (sp38) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact447 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic76 _ _ fact336 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact448 : ¬(PrespectralSpace (sp38)) :=
  propLogic76 _ _ fact338 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact449 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic71 _ _ fact341 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact450 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic76 _ _ fact343 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact451 : ¬(ZeroDimensionalSpace (sp38)) :=
  have h1064 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h1064
  have _h1063 : Nonempty (sp59) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact452 : ¬(Finite (sp38)) :=
  propLogic76 _ _ fact350 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact453 : ¬(Countable (sp38)) :=
  propLogic76 _ _ fact353 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact454 : FirstCountableTopology (sp38) :=
  propLogic71 _ _ fact356 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact455 : SecondCountableTopology (sp38) :=
  propLogic71 _ _ fact357 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact456 : ¬(BaireSpace (sp38)) :=
  propLogic76 _ _ fact358 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact457 : T0Space (sp38) :=
  propLogic71 _ _ fact360 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact458 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic76 _ _ fact361 («conditional_rule.open-extension-t-d» (X := (sp41)))
private theorem fact459 : ¬(T1Space (sp20)) :=
  have h1084 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1084
  have h1083 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1084
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1083
  have h1085 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1085
  have h1082 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1082
  have _h1081 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact460 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have h1091 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1091
  have h1090 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1091
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1090
  have h1092 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1092
  have h1089 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1089
  have _h1088 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact461 : ¬(T2Space (sp20)) :=
  have h1098 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1098
  have h1097 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1098
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1097
  have h1099 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1099
  have h1096 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1096
  have _h1095 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact462 : TopologyByExample.DSpace (sp20) :=
  propLogic71 _ _ fact366 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact463 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic76 _ _ fact367 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact464 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic76 _ _ fact368 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact465 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic76 _ _ fact369 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact466 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic76 _ _ fact370 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact467 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic76 _ _ fact371 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact468 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic76 _ _ fact372 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact469 : ¬(TopologyByExample.CoreCompactSpace (sp20)) :=
  propLogic76 _ _ fact373 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact470 : CompactSpace (sp20) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact471 : ¬(LocallyCompactSpace (sp20)) :=
  propLogic76 _ _ fact375 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact472 : ¬(PrespectralSpace (sp20)) :=
  propLogic76 _ _ fact376 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact473 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic71 _ _ fact377 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact474 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic76 _ _ fact378 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact475 : ¬(ZeroDimensionalSpace (sp20)) :=
  have h1131 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1131
  have h1130 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1131
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1130
  have h1132 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1132
  have h1129 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1129
  have _h1128 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact476 : ¬(Finite (sp20)) :=
  propLogic76 _ _ fact380 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact477 : ¬(Countable (sp20)) :=
  propLogic76 _ _ fact381 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact478 : FirstCountableTopology (sp20) :=
  propLogic71 _ _ fact382 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact479 : SecondCountableTopology (sp20) :=
  propLogic71 _ _ fact383 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact480 : ¬(BaireSpace (sp20)) :=
  propLogic76 _ _ fact384 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact481 : T0Space (sp20) :=
  propLogic71 _ _ fact385 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact482 : TopologyByExample.TDSpace (sp47) :=
  propLogic71 _ _ fact410 («conditional_rule.open-extension-t-d» (X := (sp64)))
private theorem fact483 : ¬(T1Space (sp47)) :=
  have h1151 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1151
  have h1150 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1151
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1150
  have _h1149 : Nonempty (sp64) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact484 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have h1156 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1156
  have h1155 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1156
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1155
  have _h1154 : Nonempty (sp64) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact485 : ¬(T2Space (sp47)) :=
  have h1161 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1161
  have h1160 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1161
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1160
  have _h1159 : Nonempty (sp64) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact486 : TopologyByExample.DSpace (sp47) :=
  propLogic71 _ _ fact414 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact487 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic76 _ _ fact415 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact488 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic76 _ _ fact416 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact489 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic76 _ _ fact417 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact490 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic76 _ _ fact418 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact491 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic76 _ _ fact419 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact492 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic76 _ _ fact420 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact493 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic76 _ _ fact421 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact494 : CompactSpace (sp47) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact495 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic76 _ _ fact423 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact496 : ¬(PrespectralSpace (sp47)) :=
  propLogic76 _ _ fact424 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact497 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic71 _ _ fact425 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact498 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic76 _ _ fact426 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact499 : ¬(ZeroDimensionalSpace (sp47)) :=
  have h1192 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1192
  have h1191 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1192
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h1191
  have _h1190 : Nonempty (sp64) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact500 : ¬(Finite (sp47)) :=
  propLogic76 _ _ fact428 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact501 : ¬(Countable (sp47)) :=
  propLogic76 _ _ fact429 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact502 : FirstCountableTopology (sp47) :=
  propLogic71 _ _ fact430 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact503 : SecondCountableTopology (sp47) :=
  propLogic71 _ _ fact431 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact504 : ¬(BaireSpace (sp47)) :=
  propLogic76 _ _ fact432 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact505 : T0Space (sp47) :=
  propLogic71 _ _ fact433 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact506 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact507 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1209 : Nonempty TopologyByExample.KirchSpace := inferInstance
  propLogic1 _ _ fact156 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact508 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic39 _ _ _ fact506 fact507 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact509 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact122 fact508 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact510 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact123 fact509 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact511 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic15 _ _ _ fact121 fact147 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact512 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact511 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact513 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact512 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact514 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact513 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact515 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact133 fact512 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact516 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact517 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic115 _ _ _ _ fact516 fact121 fact147 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact518 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact517 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact519 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact512 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact520 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact518 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact521 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic116 _ _ _ fact156 fact507 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact522 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic14 _ _ _ fact160 fact521 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact523 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic21 _ _ _ fact152 fact516 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact524 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic66 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact525 : ¬(T1Space (sp14)) :=
  propLogic66 _ _ _ Shared01.fact606 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact526 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic66 _ _ _ Shared01.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact527 : ¬(T2Space (sp14)) :=
  propLogic66 _ _ _ Shared01.fact743 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact528 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic65 _ _ _ Shared00.fact510 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact529 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic65 _ _ _ fact528 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact530 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic65 _ _ _ Shared00.fact527 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact531 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic65 _ _ _ fact530 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact532 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic65 _ _ _ Shared00.fact521 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact533 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic65 _ _ _ fact532 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact534 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic66 _ _ _ Shared03.fact554 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact535 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic65 _ _ _ Shared00.fact518 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact536 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic65 _ _ _ fact535 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact537 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic65 _ _ _ Shared00.fact484 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact538 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic65 _ _ _ fact537 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact539 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic65 _ _ _ Shared00.fact490 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact540 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic65 _ _ _ fact539 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact541 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic64 _ _ _ Shared03.fact162 Shared00.fact506 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact542 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact581 fact541 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact543 : ¬(CompactSpace (sp40)) :=
  propLogic66 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact544 : ¬(CompactSpace (sp14)) :=
  propLogic65 _ _ _ fact543 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact545 : LocallyCompactSpace (sp40) :=
  propLogic64 _ _ _ Shared03.fact161 Shared00.fact515 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact546 : LocallyCompactSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact562 fact545 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact547 : PrespectralSpace (sp40) :=
  propLogic64 _ _ _ Shared03.fact159 Shared00.fact500 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact548 : PrespectralSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact577 fact547 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact549 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic64 _ _ _ Shared03.fact155 Shared00.fact494 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact550 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic64 _ _ _ Shared03.fact1038 fact549 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact551 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic66 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact552 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic65 _ _ _ fact551 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact553 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic66 _ _ _ Shared01.fact747 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact554 : ¬(Finite (sp14)) :=
  propLogic66 _ _ _ Shared01.fact725 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact555 : Countable (sp40) :=
  propLogic64 _ _ _ Shared03.fact163 Shared00.fact508 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact556 : Countable (sp14) :=
  propLogic64 _ _ _ Shared03.fact592 fact555 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact557 : FirstCountableTopology (sp40) :=
  propLogic64 _ _ _ Shared03.fact166 Shared00.fact514 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact558 : FirstCountableTopology (sp14) :=
  propLogic64 _ _ _ Shared03.fact594 fact557 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact559 : SecondCountableTopology (sp40) :=
  propLogic64 _ _ _ Shared03.fact176 Shared00.fact520 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact560 : SecondCountableTopology (sp14) :=
  propLogic64 _ _ _ Shared03.fact593 fact559 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact561 : ¬(BaireSpace (sp40)) :=
  propLogic65 _ _ _ Shared00.fact489 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact562 : ¬(BaireSpace (sp14)) :=
  propLogic65 _ _ _ fact561 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact563 : T0Space (sp40) :=
  propLogic64 _ _ _ Shared03.fact179 Shared00.fact526 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact564 : T0Space (sp14) :=
  propLogic64 _ _ _ Shared03.fact552 fact563 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact565 : TopologyByExample.TDSpace (sp40) :=
  propLogic64 _ _ _ Shared03.fact180 Shared00.fact524 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact566 : ¬(T1Space (sp40)) :=
  propLogic66 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact567 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic66 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact568 : ¬(T2Space (sp40)) :=
  propLogic66 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact569 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic65 _ _ _ Shared00.fact477 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact570 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic66 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact571 : ¬(Finite (sp40)) :=
  propLogic66 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact572 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact604 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact573 : ¬(T1Space (sp39)) :=
  propLogic66 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact574 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic66 _ _ _ Shared03.fact170 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact575 : ¬(T2Space (sp39)) :=
  propLogic66 _ _ _ Shared03.fact183 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact576 : TopologyByExample.DSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact164 Shared01.fact596 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact577 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact609 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact578 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact603 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact579 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic65 _ _ _ Shared01.fact586 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact580 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact601 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact581 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact587 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact582 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact589 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact583 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact162 Shared01.fact594 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact584 : ¬(CompactSpace (sp39)) :=
  propLogic66 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact585 : LocallyCompactSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact161 Shared01.fact600 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact586 : PrespectralSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact159 Shared01.fact593 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact587 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic64 _ _ _ Shared03.fact155 Shared01.fact591 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact588 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic66 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact589 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic66 _ _ _ Shared03.fact169 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact590 : ¬(Finite (sp39)) :=
  propLogic66 _ _ _ Shared03.fact165 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact591 : Countable (sp39) :=
  propLogic64 _ _ _ Shared03.fact163 Shared01.fact595 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact592 : FirstCountableTopology (sp39) :=
  propLogic64 _ _ _ Shared03.fact166 Shared01.fact598 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact593 : SecondCountableTopology (sp39) :=
  propLogic64 _ _ _ Shared03.fact176 Shared01.fact602 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact594 : ¬(BaireSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact588 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact595 : T0Space (sp39) :=
  propLogic64 _ _ _ Shared03.fact179 Shared01.fact605 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact596 : TopologyByExample.TDSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact180 Shared03.fact361 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact597 : ¬(T1Space (sp63)) :=
  propLogic55 _ _ _ Shared03.fact182 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact598 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic57 _ _ _ Shared02.fact510 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact599 : ¬(T2Space (sp63)) :=
  propLogic57 _ _ _ Shared02.fact523 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact600 : TopologyByExample.DSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact164 Shared03.fact330 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact601 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact331 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact602 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact332 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact603 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic57 _ _ _ Shared03.fact327 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact604 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact362 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact605 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact334 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact606 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact333 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact607 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact162 Shared03.fact348 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact608 : ¬(CompactSpace (sp63)) :=
  propLogic55 _ _ _ Shared03.fact158 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact609 : LocallyCompactSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact161 Shared03.fact347 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact610 : PrespectralSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact159 Shared03.fact345 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact611 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic62 _ _ _ Shared03.fact155 Shared03.fact343 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact612 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic55 _ _ _ Shared03.fact171 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact613 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic57 _ _ _ Shared02.fact527 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact614 : ¬(Finite (sp63)) :=
  propLogic57 _ _ _ Shared03.fact354 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact615 : Countable (sp63) :=
  propLogic62 _ _ _ Shared03.fact163 Shared03.fact336 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact616 : FirstCountableTopology (sp63) :=
  propLogic62 _ _ _ Shared03.fact166 Shared03.fact357 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact617 : SecondCountableTopology (sp63) :=
  propLogic62 _ _ _ Shared03.fact176 Shared03.fact356 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact618 : ¬(BaireSpace (sp63)) :=
  propLogic57 _ _ _ Shared03.fact339 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact619 : T0Space (sp63) :=
  propLogic62 _ _ _ Shared03.fact179 Shared03.fact367 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact620 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic66 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact621 : ¬(T1Space (sp28)) :=
  propLogic66 _ _ _ Shared01.fact606 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact622 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic66 _ _ _ Shared01.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact623 : ¬(T2Space (sp28)) :=
  propLogic66 _ _ _ Shared01.fact743 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact624 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact953 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact625 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact989 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact626 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact975 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact627 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic66 _ _ _ Shared03.fact554 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact628 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic64 _ _ _ Shared00.fact142 Shared01.fact971 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact629 : TopologyByExample.BSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact150 Shared03.fact300 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact630 : TopologyByExample.BSpace (sp28) :=
  propLogic64 _ _ _ Shared03.fact558 fact629 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact631 : TopologyByExample.CSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact154 Shared03.fact302 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact632 : TopologyByExample.CSpace (sp28) :=
  propLogic64 _ _ _ Shared03.fact561 fact631 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact633 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic64 _ _ _ Shared03.fact581 Shared01.fact952 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact634 : ¬(CompactSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact945 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact635 : LocallyCompactSpace (sp28) :=
  propLogic64 _ _ _ Shared03.fact562 Shared01.fact964 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact636 : PrespectralSpace (sp28) :=
  propLogic64 _ _ _ Shared03.fact577 Shared01.fact949 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact637 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact155 Shared03.fact304 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact638 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic64 _ _ _ Shared03.fact1038 fact637 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact639 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact966 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact640 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic66 _ _ _ Shared01.fact747 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact641 : ¬(Finite (sp28)) :=
  propLogic66 _ _ _ Shared01.fact725 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact642 : Countable (sp57) :=
  propLogic63 _ _ _ Shared03.fact163 Shared03.fact309 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact643 : Countable (sp28) :=
  propLogic64 _ _ _ Shared03.fact592 fact642 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact644 : FirstCountableTopology (sp28) :=
  propLogic64 _ _ _ Shared03.fact594 Shared01.fact957 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact645 : SecondCountableTopology (sp28) :=
  propLogic64 _ _ _ Shared03.fact593 Shared01.fact974 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact646 : ¬(BaireSpace (sp28)) :=
  propLogic65 _ _ _ Shared01.fact941 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact647 : T0Space (sp28) :=
  propLogic64 _ _ _ Shared03.fact552 Shared01.fact978 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact648 : TopologyByExample.TDSpace (sp57) :=
  propLogic63 _ _ _ Shared03.fact180 Shared03.fact319 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact649 : AlexandrovDiscrete (sp57) :=
  propLogic63 _ _ _ Shared03.fact149 Shared03.fact299 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact650 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic76 _ _ fact572 («conditional_rule.open-extension-t-d» (X := (sp39)))
private theorem fact651 : ¬(T1Space (sp16)) :=
  have h1495 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1495
  have _h1494 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp39)))
private theorem fact652 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have h1499 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1499
  have _h1498 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp39)))
private theorem fact653 : ¬(T2Space (sp16)) :=
  have h1503 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1503
  have _h1502 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp39)))
private theorem fact654 : TopologyByExample.DSpace (sp16) :=
  propLogic71 _ _ fact576 («conditional_rule.open-extension-d-space» (X := (sp39)))
private theorem fact655 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic76 _ _ fact577 («conditional_rule.open-extension-well-filtered» (X := (sp39)))
private theorem fact656 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic76 _ _ fact578 («conditional_rule.open-extension-sober» (X := (sp39)))
private theorem fact657 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic76 _ _ fact579 («conditional_rule.open-extension-alexandrov» (X := (sp39)))
private theorem fact658 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic76 _ _ fact580 («conditional_rule.open-extension-scott» (X := (sp39)))
private theorem fact659 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic76 _ _ fact581 («conditional_rule.open-extension-b-space» (X := (sp39)))
private theorem fact660 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic76 _ _ fact582 («conditional_rule.open-extension-c-space» (X := (sp39)))
private theorem fact661 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic71 _ _ fact583 («conditional_rule.open-extension-core-compact» (X := (sp39)))
private theorem fact662 : CompactSpace (sp16) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp39)))
private theorem fact663 : LocallyCompactSpace (sp16) :=
  propLogic71 _ _ fact585 («conditional_rule.open-extension-locally-compact» (X := (sp39)))
private theorem fact664 : PrespectralSpace (sp16) :=
  propLogic71 _ _ fact586 («conditional_rule.open-extension-compact-open-basis» (X := (sp39)))
private theorem fact665 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic71 _ _ fact587 («conditional_rule.open-extension-coherent» (X := (sp39)))
private theorem fact666 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic76 _ _ fact588 («conditional_rule.open-extension-noetherian» (X := (sp39)))
private theorem fact667 : ¬(ZeroDimensionalSpace (sp16)) :=
  have h1533 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1533
  have _h1532 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact668 : ¬(Finite (sp16)) :=
  propLogic76 _ _ fact590 («conditional_rule.open-extension-finite» (X := (sp39)))
private theorem fact669 : Countable (sp16) :=
  propLogic71 _ _ fact591 («conditional_rule.open-extension-countable» (X := (sp39)))
private theorem fact670 : FirstCountableTopology (sp16) :=
  propLogic71 _ _ fact592 («conditional_rule.open-extension-first-countable» (X := (sp39)))
private theorem fact671 : SecondCountableTopology (sp16) :=
  propLogic71 _ _ fact593 («conditional_rule.open-extension-second-countable» (X := (sp39)))
private theorem fact672 : ¬(BaireSpace (sp16)) :=
  propLogic76 _ _ fact594 («conditional_rule.open-extension-baire» (X := (sp39)))
private theorem fact673 : T0Space (sp16) :=
  propLogic71 _ _ fact595 («conditional_rule.open-extension-t0» (X := (sp39)))
private theorem fact674 : TopologyByExample.TDSpace (sp44) :=
  propLogic71 _ _ fact596 («conditional_rule.open-extension-t-d» (X := (sp63)))
private theorem fact675 : ¬(T1Space (sp44)) :=
  have h1551 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1551
  have _h1550 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact676 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have h1555 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1555
  have _h1554 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact677 : ¬(T2Space (sp44)) :=
  have h1559 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1559
  have _h1558 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact678 : TopologyByExample.DSpace (sp44) :=
  propLogic71 _ _ fact600 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact679 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic76 _ _ fact601 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact680 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic76 _ _ fact602 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact681 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic76 _ _ fact603 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact682 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic76 _ _ fact604 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact683 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic76 _ _ fact605 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact684 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic76 _ _ fact606 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact685 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic71 _ _ fact607 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact686 : CompactSpace (sp44) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact687 : LocallyCompactSpace (sp44) :=
  propLogic71 _ _ fact609 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact688 : PrespectralSpace (sp44) :=
  propLogic71 _ _ fact610 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact689 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic71 _ _ fact611 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact690 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic76 _ _ fact612 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact691 : ¬(ZeroDimensionalSpace (sp44)) :=
  have h1589 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1589
  have _h1588 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact692 : ¬(Finite (sp44)) :=
  propLogic76 _ _ fact614 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact693 : Countable (sp44) :=
  propLogic71 _ _ fact615 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact694 : FirstCountableTopology (sp44) :=
  propLogic71 _ _ fact616 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact695 : SecondCountableTopology (sp44) :=
  propLogic71 _ _ fact617 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact696 : ¬(BaireSpace (sp44)) :=
  propLogic76 _ _ fact618 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact697 : T0Space (sp44) :=
  propLogic71 _ _ fact619 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact698 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic76 _ _ fact620 («conditional_rule.open-extension-t-d» (X := (sp28)))
private theorem fact699 : ¬(T1Space (sp8)) :=
  have h1607 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1607
  have _h1606 : Nonempty (sp28) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact700 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have h1611 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1611
  have _h1610 : Nonempty (sp28) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact701 : ¬(T2Space (sp8)) :=
  have h1615 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1615
  have _h1614 : Nonempty (sp28) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact702 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic76 _ _ fact624 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact703 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic76 _ _ fact625 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact704 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic76 _ _ fact626 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact705 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic76 _ _ fact627 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact706 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic71 _ _ fact628 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact707 : TopologyByExample.BSpace (sp8) :=
  propLogic71 _ _ fact630 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact708 : TopologyByExample.CSpace (sp8) :=
  propLogic71 _ _ fact632 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact709 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic71 _ _ fact633 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact710 : CompactSpace (sp8) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact711 : LocallyCompactSpace (sp8) :=
  propLogic71 _ _ fact635 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact712 : PrespectralSpace (sp8) :=
  propLogic71 _ _ fact636 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact713 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic71 _ _ fact638 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact714 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic76 _ _ fact639 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact715 : ¬(ZeroDimensionalSpace (sp8)) :=
  have h1645 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h1645
  have _h1644 : Nonempty (sp28) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact716 : ¬(Finite (sp8)) :=
  propLogic76 _ _ fact641 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact717 : Countable (sp8) :=
  propLogic71 _ _ fact643 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact718 : FirstCountableTopology (sp8) :=
  propLogic71 _ _ fact644 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact719 : SecondCountableTopology (sp8) :=
  propLogic71 _ _ fact645 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact720 : ¬(BaireSpace (sp8)) :=
  propLogic76 _ _ fact646 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact721 : T0Space (sp8) :=
  propLogic71 _ _ fact647 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact722 : TopologyByExample.TDSpace (sp34) :=
  propLogic71 _ _ fact648 («conditional_rule.open-extension-t-d» (X := (sp57)))
private theorem fact723 : ¬(T1Space (sp34)) :=
  have h1663 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1663
  have _h1662 : Nonempty (sp57) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact724 : ¬(TopologyByExample.KCSpace (sp34)) :=
  have h1667 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1667
  have _h1666 : Nonempty (sp57) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact725 : ¬(T2Space (sp34)) :=
  have h1671 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1671
  have _h1670 : Nonempty (sp57) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact726 : ¬(TopologyByExample.DSpace (sp34)) :=
  propLogic76 _ _ Shared01.fact953 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact727 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic76 _ _ Shared01.fact989 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact728 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic76 _ _ Shared01.fact975 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact729 : AlexandrovDiscrete (sp34) :=
  propLogic71 _ _ fact649 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact730 : TopologyByExample.ScottTopologySpace (sp34) :=
  propLogic71 _ _ Shared01.fact971 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact731 : TopologyByExample.BSpace (sp34) :=
  propLogic71 _ _ fact629 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact732 : TopologyByExample.CSpace (sp34) :=
  propLogic71 _ _ fact631 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact733 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic71 _ _ Shared01.fact952 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact734 : CompactSpace (sp34) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact735 : LocallyCompactSpace (sp34) :=
  propLogic71 _ _ Shared01.fact964 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact736 : PrespectralSpace (sp34) :=
  propLogic71 _ _ Shared01.fact949 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact737 : TopologyByExample.CoherentSpace (sp34) :=
  propLogic71 _ _ fact637 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact738 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic76 _ _ Shared01.fact966 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact739 : ¬(ZeroDimensionalSpace (sp34)) :=
  have h1701 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h1701
  have _h1700 : Nonempty (sp57) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact740 : ¬(Finite (sp34)) :=
  propLogic76 _ _ Shared01.fact955 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact741 : Countable (sp34) :=
  propLogic71 _ _ fact642 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact742 : FirstCountableTopology (sp34) :=
  propLogic71 _ _ Shared01.fact957 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact743 : SecondCountableTopology (sp34) :=
  propLogic71 _ _ Shared01.fact974 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact744 : ¬(BaireSpace (sp34)) :=
  propLogic76 _ _ Shared01.fact941 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact745 : T0Space (sp34) :=
  propLogic71 _ _ Shared01.fact978 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact746 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic76 _ _ Shared03.fact884 («conditional_rule.closed-extension-t-d» (X := (sp56)))
private theorem fact747 : ¬(T1Space (sp29)) :=
  have h1719 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1719
  have h1720 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1720
  have _h1718 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp56)))
private theorem fact748 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have h1724 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1724
  have h1725 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1725
  have _h1723 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp56)))
private theorem fact749 : ¬(T2Space (sp29)) :=
  have h1729 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1729
  have h1730 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1730
  have _h1728 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp56)))
private theorem fact750 : TopologyByExample.DSpace (sp29) :=
  propLogic71 _ _ Shared03.fact865 («conditional_rule.closed-extension-d-space» (X := (sp56)))
private theorem fact751 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic76 _ _ Shared03.fact888 («conditional_rule.closed-extension-well-filtered» (X := (sp56)))
private theorem fact752 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic76 _ _ Shared03.fact882 («conditional_rule.closed-extension-sober» (X := (sp56)))
private theorem fact753 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic93 _ _ Shared03.fact843 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp56)))
private theorem fact754 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic94 _ _ _ Shared03.fact878 («conditional_rule.closed-extension-scott» (X := (sp56)))
private theorem fact755 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic76 _ _ Shared03.fact848 («conditional_rule.closed-extension-b-space» (X := (sp56)))
private theorem fact756 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic76 _ _ Shared03.fact849 («conditional_rule.closed-extension-c-space» (X := (sp56)))
private theorem fact757 : ¬(TopologyByExample.CoreCompactSpace (sp29)) :=
  propLogic76 _ _ Shared03.fact856 («conditional_rule.closed-extension-core-compact» (X := (sp56)))
private theorem fact758 : ¬(CompactSpace (sp29)) :=
  propLogic76 _ _ fact3 («conditional_rule.closed-extension-compact» (X := (sp56)))
private theorem fact759 : ¬(LocallyCompactSpace (sp29)) :=
  propLogic76 _ _ Shared03.fact869 («conditional_rule.closed-extension-locally-compact» (X := (sp56)))
private theorem fact760 : ¬(PrespectralSpace (sp29)) :=
  propLogic76 _ _ Shared03.fact855 («conditional_rule.closed-extension-compact-open-basis» (X := (sp56)))
private theorem fact761 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic76 _ _ Shared03.fact851 («conditional_rule.closed-extension-coherent» (X := (sp56)))
private theorem fact762 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic76 _ _ Shared03.fact872 («conditional_rule.closed-extension-noetherian» (X := (sp56)))
private theorem fact763 : ¬(ZeroDimensionalSpace (sp29)) :=
  have h1760 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h1760
  have h1761 : Nonempty TopologyByExample.JohnstoneDcpoSpace := inferInstance
  let : Nonempty TopologyByExample.JohnstoneDcpoSpace := h1761
  have _h1759 : Nonempty (sp56) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact764 : ¬(Finite (sp29)) :=
  propLogic76 _ _ Shared03.fact867 («conditional_rule.closed-extension-finite» (X := (sp56)))
private theorem fact765 : ¬(Countable (sp29)) :=
  propLogic76 _ _ Shared03.fact861 («conditional_rule.closed-extension-countable» (X := (sp56)))
private theorem fact766 : ¬(FirstCountableTopology (sp29)) :=
  propLogic76 _ _ Shared03.fact868 («conditional_rule.closed-extension-first-countable» (X := (sp56)))
private theorem fact767 : ¬(SecondCountableTopology (sp29)) :=
  propLogic76 _ _ Shared03.fact879 («conditional_rule.closed-extension-second-countable» (X := (sp56)))
private theorem fact768 : BaireSpace (sp29) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp56)))
private theorem fact769 : T0Space (sp29) :=
  propLogic71 _ _ Shared03.fact887 («conditional_rule.closed-extension-t0» (X := (sp56)))
private theorem fact770 : TopologyByExample.TDSpace (sp5) :=
  propLogic71 _ _ fact37 («conditional_rule.closed-extension-t-d» (X := (sp23)))
private theorem fact771 : ¬(T1Space (sp5)) :=
  have h1779 : Nonempty (sp65) := inferInstance
  let : Nonempty (sp65) := h1779
  have _h1778 : Nonempty (sp23) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact772 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have h1783 : Nonempty (sp65) := inferInstance
  let : Nonempty (sp65) := h1783
  have _h1782 : Nonempty (sp23) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact773 : ¬(T2Space (sp5)) :=
  have h1787 : Nonempty (sp65) := inferInstance
  let : Nonempty (sp65) := h1787
  have _h1786 : Nonempty (sp23) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact774 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic76 _ _ fact45 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact775 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic76 _ _ fact47 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact776 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic76 _ _ fact49 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact777 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic93 _ _ fact50 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact778 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic94 _ _ _ fact51 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact779 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic76 _ _ fact52 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact780 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic76 _ _ fact53 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact781 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic71 _ _ fact55 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact782 : ¬(CompactSpace (sp5)) :=
  propLogic76 _ _ fact57 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact783 : LocallyCompactSpace (sp5) :=
  propLogic71 _ _ fact59 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact784 : ¬(PrespectralSpace (sp5)) :=
  propLogic76 _ _ fact60 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact785 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic76 _ _ fact62 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact786 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic76 _ _ fact63 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact787 : ¬(ZeroDimensionalSpace (sp5)) :=
  have h1817 : Nonempty (sp65) := inferInstance
  let : Nonempty (sp65) := h1817
  have _h1816 : Nonempty (sp23) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact788 : ¬(Finite (sp5)) :=
  propLogic76 _ _ fact65 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact789 : ¬(Countable (sp5)) :=
  propLogic76 _ _ fact66 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact790 : ¬(FirstCountableTopology (sp5)) :=
  propLogic76 _ _ fact67 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact791 : ¬(SecondCountableTopology (sp5)) :=
  propLogic76 _ _ fact68 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact792 : BaireSpace (sp5) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact793 : T0Space (sp5) :=
  propLogic71 _ _ fact72 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact794 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic76 _ _ fact73 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact795 : ¬(T1Space (sp3)) :=
  have h1835 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1835
  have _h1834 : Nonempty (sp19) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp19)))
private theorem fact796 : ¬(TopologyByExample.KCSpace (sp3)) :=
  have h1839 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1839
  have _h1838 : Nonempty (sp19) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp19)))
private theorem fact797 : ¬(T2Space (sp3)) :=
  have h1843 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1843
  have _h1842 : Nonempty (sp19) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp19)))
private theorem fact798 : TopologyByExample.DSpace (sp3) :=
  propLogic71 _ _ fact80 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact799 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic76 _ _ fact82 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact800 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic76 _ _ fact84 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact801 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic93 _ _ fact86 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact802 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic94 _ _ _ fact88 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact803 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic76 _ _ fact90 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact804 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic76 _ _ fact92 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact805 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic71 _ _ fact94 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact806 : ¬(CompactSpace (sp3)) :=
  propLogic76 _ _ fact96 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact807 : LocallyCompactSpace (sp3) :=
  propLogic71 _ _ fact98 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact808 : ¬(PrespectralSpace (sp3)) :=
  propLogic76 _ _ fact100 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact809 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic76 _ _ fact102 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact810 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic76 _ _ fact104 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact811 : ¬(ZeroDimensionalSpace (sp3)) :=
  have h1873 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  let : Nonempty TopologyByExample.SpecRealSpace := h1873
  have _h1872 : Nonempty (sp19) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp19)))
private theorem fact812 : ¬(Finite (sp3)) :=
  propLogic76 _ _ fact108 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact813 : ¬(Countable (sp3)) :=
  propLogic76 _ _ fact110 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact814 : ¬(FirstCountableTopology (sp3)) :=
  propLogic76 _ _ fact112 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact815 : ¬(SecondCountableTopology (sp3)) :=
  propLogic76 _ _ fact114 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact816 : BaireSpace (sp3) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact817 : T0Space (sp3) :=
  propLogic71 _ _ fact118 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact818 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have h1889 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1889
  have h1890 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1889
    exact (inferInstance))
  let : Nonempty Bool := h1890
  have _h1888 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1889
    let h_nonempty := h1890
    exact (inferInstance))
  have _h1891 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact907 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact819 : ¬(T1Space (sp51)) :=
  have h1895 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1895
  have h1896 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1895
    exact (inferInstance))
  let : Nonempty Bool := h1896
  have _h1894 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1895
    let h_nonempty := h1896
    exact (inferInstance))
  have _h1897 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact910 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact820 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have h1901 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1901
  have h1902 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1901
    exact (inferInstance))
  let : Nonempty Bool := h1902
  have _h1900 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1901
    let h_nonempty := h1902
    exact (inferInstance))
  have _h1903 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic48 _ _ _ Shared01.fact134 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact821 : ¬(T2Space (sp51)) :=
  have h1907 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1907
  have h1908 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1907
    exact (inferInstance))
  let : Nonempty Bool := h1908
  have _h1906 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1907
    let h_nonempty := h1908
    exact (inferInstance))
  have _h1909 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact138 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact822 : TopologyByExample.DSpace (sp51) :=
  propLogic11 _ _ _ Shared01.fact131 Shared03.fact900 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact823 : TopologyByExample.SoberSpace (sp51) :=
  propLogic11 _ _ _ Shared01.fact136 Shared03.fact893 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact824 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic4 _ _ fact823 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact825 : ¬(AlexandrovDiscrete (sp51)) :=
  have h1919 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1919
  have h1920 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1919
    exact (inferInstance))
  let : Nonempty Bool := h1920
  have _h1918 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1919
    let h_nonempty := h1920
    exact (inferInstance))
  have _h1921 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact115 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact826 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have h1925 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1925
  have h1926 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1925
    exact (inferInstance))
  let : Nonempty Bool := h1926
  have _h1924 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1925
    let h_nonempty := h1926
    exact (inferInstance))
  have _h1927 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared01.fact135 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact827 : ¬(TopologyByExample.BSpace (sp51)) :=
  have h1931 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1931
  have h1932 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1931
    exact (inferInstance))
  let : Nonempty Bool := h1932
  have _h1930 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1931
    let h_nonempty := h1932
    exact (inferInstance))
  have _h1933 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact114 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact828 : ¬(TopologyByExample.CSpace (sp51)) :=
  have h1937 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1937
  have h1938 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1937
    exact (inferInstance))
  let : Nonempty Bool := h1938
  have _h1936 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1937
    let h_nonempty := h1938
    exact (inferInstance))
  have _h1939 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact120 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact829 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic11 _ _ _ Shared01.fact128 Shared02.fact557 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact830 : ¬(CompactSpace (sp51)) :=
  have h1945 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1945
  have h1946 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1945
    exact (inferInstance))
  let : Nonempty Bool := h1946
  have _h1944 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1945
    let h_nonempty := h1946
    exact (inferInstance))
  have _h1947 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact124 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact831 : LocallyCompactSpace (sp51) :=
  propLogic11 _ _ _ Shared01.fact127 Shared03.fact892 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact832 : ¬(PrespectralSpace (sp51)) :=
  have h1953 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1953
  have h1954 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1953
    exact (inferInstance))
  let : Nonempty Bool := h1954
  have _h1952 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1953
    let h_nonempty := h1954
    exact (inferInstance))
  have _h1955 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact113 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact833 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have h1959 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1959
  have h1960 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1959
    exact (inferInstance))
  let : Nonempty Bool := h1960
  have _h1958 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1959
    let h_nonempty := h1960
    exact (inferInstance))
  have _h1961 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic59 _ _ _ _ _ Shared01.fact121 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact834 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have h1965 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1965
  have h1966 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1965
    exact (inferInstance))
  let : Nonempty Bool := h1966
  have _h1964 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1965
    let h_nonempty := h1966
    exact (inferInstance))
  have _h1967 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact132 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact835 : ¬(ZeroDimensionalSpace (sp51)) :=
  have h1971 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1971
  have h1972 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1971
    exact (inferInstance))
  let : Nonempty Bool := h1972
  have _h1970 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1971
    let h_nonempty := h1972
    exact (inferInstance))
  have _h1973 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact139 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact836 : ¬(Finite (sp51)) :=
  have h1977 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1977
  have h1978 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1977
    exact (inferInstance))
  let : Nonempty Bool := h1978
  have _h1976 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1977
    let h_nonempty := h1978
    exact (inferInstance))
  have _h1979 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact133 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact837 : ¬(Countable (sp51)) :=
  have h1983 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1983
  have h1984 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1983
    exact (inferInstance))
  let : Nonempty Bool := h1984
  have _h1982 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1983
    let h_nonempty := h1984
    exact (inferInstance))
  have _h1985 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact130 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact838 : ¬(FirstCountableTopology (sp51)) :=
  have h1989 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1989
  have h1990 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1989
    exact (inferInstance))
  let : Nonempty Bool := h1990
  have _h1988 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1989
    let h_nonempty := h1990
    exact (inferInstance))
  propLogic30 _ _ Shared02.fact871 («conditional_rule.product-first-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact839 : ¬(SecondCountableTopology (sp51)) :=
  have h1994 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1994
  have h1995 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1994
    exact (inferInstance))
  let : Nonempty Bool := h1995
  have _h1993 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1994
    let h_nonempty := h1995
    exact (inferInstance))
  propLogic30 _ _ Shared02.fact881 («conditional_rule.product-second-countable-second-factor» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact840 : BaireSpace (sp51) :=
  have h1999 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h1999
  have h2000 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h1999
    exact (inferInstance))
  let : Nonempty Bool := h2000
  have _h1998 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h1999
    let h_nonempty := h2000
    exact (inferInstance))
  have _h2001 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  propLogic42 _ _ _ _ _ _ _ Shared01.fact117 Shared03.fact892 Shared03.fact894 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact841 : T0Space (sp51) :=
  propLogic11 _ _ _ Shared01.fact137 Shared03.fact899 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact842 : TopologyByExample.TDSpace (sp54) :=
  propLogic71 _ _ Shared03.fact206 («conditional_rule.open-extension-t-d» (X := (sp65)))
private theorem fact843 : ¬(T1Space (sp54)) :=
  have _h2008 : Nonempty (sp65) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact844 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2011 : Nonempty (sp65) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact845 : ¬(T2Space (sp54)) :=
  have _h2014 : Nonempty (sp65) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact846 : TopologyByExample.DSpace (sp54) :=
  propLogic71 _ _ Shared03.fact215 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact847 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic33 _ _ _ _ _ _ _ _ _ _ Shared03.fact188 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact848 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic71 _ _ fact847 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact849 : TopologyByExample.SoberSpace (sp54) :=
  propLogic71 _ _ Shared03.fact228 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact850 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic76 _ _ Shared03.fact186 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact851 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic76 _ _ Shared03.fact225 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact852 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic76 _ _ Shared03.fact198 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact853 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic76 _ _ Shared03.fact207 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact854 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic71 _ _ Shared03.fact210 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact855 : CompactSpace (sp54) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact856 : LocallyCompactSpace (sp54) :=
  propLogic71 _ _ Shared03.fact209 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact857 : ¬(PrespectralSpace (sp54)) :=
  propLogic76 _ _ Shared03.fact197 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact858 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic27 _ _ _ _ _ _ _ _ _ _ Shared03.fact188 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact859 : TopologyByExample.CoherentSpace (sp54) :=
  propLogic71 _ _ fact858 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact860 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic76 _ _ Shared03.fact224 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact861 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2047 : Nonempty (sp65) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact862 : ¬(Finite (sp54)) :=
  propLogic76 _ _ Shared03.fact219 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact863 : ¬(Countable (sp54)) :=
  propLogic76 _ _ Shared03.fact214 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact864 : ¬(FirstCountableTopology (sp54)) :=
  propLogic76 _ _ Shared03.fact223 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact865 : ¬(SecondCountableTopology (sp54)) :=
  propLogic76 _ _ Shared03.fact227 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact866 : BaireSpace (sp54) :=
  propLogic71 _ _ Shared03.fact203 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact867 : T0Space (sp54) :=
  propLogic71 _ _ Shared03.fact230 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact868 : T2Space (sp65) :=
  propLogic104 _ _ _ Shared03.fact188 Shared03.fact201 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact869 : TopologyByExample.TDSpace (sp25) :=
  propLogic62 _ _ _ fact308 Shared00.fact580 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact870 : ¬(T1Space (sp25)) :=
  propLogic57 _ _ _ Shared00.fact583 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact871 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic57 _ _ _ Shared00.fact571 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact872 : ¬(T2Space (sp25)) :=
  propLogic57 _ _ _ Shared00.fact584 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact873 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic57 _ _ _ Shared00.fact567 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact874 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic57 _ _ _ Shared00.fact585 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact875 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic57 _ _ _ Shared00.fact578 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact876 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic55 _ _ _ fact318 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact877 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic55 _ _ _ fact320 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact878 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic55 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact879 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic55 _ _ _ fact325 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact880 : ¬(TopologyByExample.CoreCompactSpace (sp25)) :=
  propLogic55 _ _ _ fact330 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact881 : ¬(CompactSpace (sp25)) :=
  propLogic55 _ _ _ fact334 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact882 : ¬(LocallyCompactSpace (sp25)) :=
  propLogic55 _ _ _ fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact883 : ¬(PrespectralSpace (sp25)) :=
  propLogic55 _ _ _ fact337 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact884 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic57 _ _ _ Shared00.fact565 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact885 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic55 _ _ _ fact342 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact886 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic55 _ _ _ fact345 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact887 : ¬(Finite (sp25)) :=
  propLogic55 _ _ _ fact349 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact888 : ¬(Countable (sp25)) :=
  propLogic55 _ _ _ fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact889 : FirstCountableTopology (sp25) :=
  propLogic62 _ _ _ fact355 Shared00.fact570 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact890 : SecondCountableTopology (sp25) :=
  propLogic62 _ _ _ fact354 Shared00.fact574 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact891 : BaireSpace TopologyByExample.KTopology := TopologyByExample.KTopology.baireSpace
private theorem fact892 : BaireSpace (sp25) :=
  propLogic62 _ _ _ fact891 Shared00.fact564 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact893 : T0Space (sp25) :=
  propLogic62 _ _ _ fact359 Shared00.fact581 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact894 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic57 _ _ _ Shared00.fact666 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact895 : ¬(T1Space (sp35)) :=
  propLogic57 _ _ _ Shared00.fact669 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact896 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic57 _ _ _ Shared00.fact659 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact897 : ¬(T2Space (sp35)) :=
  propLogic57 _ _ _ Shared00.fact670 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact898 : TopologyByExample.DSpace (sp35) :=
  propLogic62 _ _ _ fact365 Shared00.fact655 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact899 : TopologyByExample.WellFilteredSpace TopologyByExample.KTopology :=
  propLogic4 _ _ fact339 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact900 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic62 _ _ _ fact899 Shared00.fact671 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact901 : TopologyByExample.SoberSpace (sp35) :=
  propLogic62 _ _ _ fact329 Shared00.fact665 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact902 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic55 _ _ _ fact318 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact903 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic55 _ _ _ fact320 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact904 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic55 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact905 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic55 _ _ _ fact325 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact906 : ¬(TopologyByExample.CoreCompactSpace (sp35)) :=
  propLogic55 _ _ _ fact330 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact907 : ¬(CompactSpace (sp35)) :=
  propLogic55 _ _ _ fact334 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact908 : ¬(LocallyCompactSpace (sp35)) :=
  propLogic55 _ _ _ fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact909 : ¬(PrespectralSpace (sp35)) :=
  propLogic55 _ _ _ fact337 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact910 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic57 _ _ _ Shared00.fact647 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact911 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic55 _ _ _ fact342 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact912 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic55 _ _ _ fact345 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact913 : ¬(Finite (sp35)) :=
  propLogic55 _ _ _ fact349 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact914 : ¬(Countable (sp35)) :=
  propLogic55 _ _ _ fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact915 : FirstCountableTopology (sp35) :=
  propLogic62 _ _ _ fact355 Shared00.fact658 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact916 : SecondCountableTopology (sp35) :=
  propLogic62 _ _ _ fact354 Shared00.fact663 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact917 : BaireSpace (sp35) :=
  propLogic62 _ _ _ fact891 Shared00.fact640 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact918 : T0Space (sp35) :=
  propLogic62 _ _ _ fact359 Shared00.fact668 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact919 : TopologyByExample.TDSpace (sp7) :=
  propLogic71 _ _ fact869 («conditional_rule.open-extension-t-d» (X := (sp25)))
private theorem fact920 : ¬(T1Space (sp7)) :=
  have h2166 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2166
  have h2167 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2167
  have h2165 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2165
  have _h2164 : Nonempty (sp25) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp25)))
private theorem fact921 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have h2172 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2172
  have h2173 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2173
  have h2171 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2171
  have _h2170 : Nonempty (sp25) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp25)))
private theorem fact922 : ¬(T2Space (sp7)) :=
  have h2178 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2178
  have h2179 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2179
  have h2177 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2177
  have _h2176 : Nonempty (sp25) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp25)))
private theorem fact923 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic76 _ _ fact873 («conditional_rule.open-extension-d-space» (X := (sp25)))
private theorem fact924 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic76 _ _ fact874 («conditional_rule.open-extension-well-filtered» (X := (sp25)))
private theorem fact925 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic76 _ _ fact875 («conditional_rule.open-extension-sober» (X := (sp25)))
private theorem fact926 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic76 _ _ fact876 («conditional_rule.open-extension-alexandrov» (X := (sp25)))
private theorem fact927 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic76 _ _ fact877 («conditional_rule.open-extension-scott» (X := (sp25)))
private theorem fact928 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic76 _ _ fact878 («conditional_rule.open-extension-b-space» (X := (sp25)))
private theorem fact929 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic76 _ _ fact879 («conditional_rule.open-extension-c-space» (X := (sp25)))
private theorem fact930 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic76 _ _ fact880 («conditional_rule.open-extension-core-compact» (X := (sp25)))
private theorem fact931 : CompactSpace (sp7) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp25)))
private theorem fact932 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic76 _ _ fact882 («conditional_rule.open-extension-locally-compact» (X := (sp25)))
private theorem fact933 : ¬(PrespectralSpace (sp7)) :=
  propLogic76 _ _ fact883 («conditional_rule.open-extension-compact-open-basis» (X := (sp25)))
private theorem fact934 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic76 _ _ fact884 («conditional_rule.open-extension-coherent» (X := (sp25)))
private theorem fact935 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic76 _ _ fact885 («conditional_rule.open-extension-noetherian» (X := (sp25)))
private theorem fact936 : ¬(ZeroDimensionalSpace (sp7)) :=
  have h2210 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2210
  have h2211 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2211
  have h2209 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2209
  have _h2208 : Nonempty (sp25) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp25)))
private theorem fact937 : ¬(Finite (sp7)) :=
  propLogic76 _ _ fact887 («conditional_rule.open-extension-finite» (X := (sp25)))
private theorem fact938 : ¬(Countable (sp7)) :=
  propLogic76 _ _ fact888 («conditional_rule.open-extension-countable» (X := (sp25)))
private theorem fact939 : FirstCountableTopology (sp7) :=
  propLogic71 _ _ fact889 («conditional_rule.open-extension-first-countable» (X := (sp25)))
private theorem fact940 : SecondCountableTopology (sp7) :=
  propLogic71 _ _ fact890 («conditional_rule.open-extension-second-countable» (X := (sp25)))
private theorem fact941 : BaireSpace (sp7) :=
  propLogic71 _ _ fact892 («conditional_rule.open-extension-baire» (X := (sp25)))
private theorem fact942 : T0Space (sp7) :=
  propLogic71 _ _ fact893 («conditional_rule.open-extension-t0» (X := (sp25)))
private theorem fact943 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic76 _ _ fact894 («conditional_rule.open-extension-t-d» (X := (sp35)))
private theorem fact944 : ¬(T1Space (sp13)) :=
  have h2230 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2230
  have h2231 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2231
  have h2229 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2229
  have _h2228 : Nonempty (sp35) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp35)))
private theorem fact945 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have h2236 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2236
  have h2237 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2237
  have h2235 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2235
  have _h2234 : Nonempty (sp35) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp35)))
private theorem fact946 : ¬(T2Space (sp13)) :=
  have h2242 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2242
  have h2243 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2243
  have h2241 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2241
  have _h2240 : Nonempty (sp35) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp35)))
private theorem fact947 : TopologyByExample.DSpace (sp13) :=
  propLogic71 _ _ fact898 («conditional_rule.open-extension-d-space» (X := (sp35)))
private theorem fact948 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic71 _ _ fact900 («conditional_rule.open-extension-well-filtered» (X := (sp35)))
private theorem fact949 : TopologyByExample.SoberSpace (sp13) :=
  propLogic71 _ _ fact901 («conditional_rule.open-extension-sober» (X := (sp35)))
private theorem fact950 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic76 _ _ fact902 («conditional_rule.open-extension-alexandrov» (X := (sp35)))
private theorem fact951 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic76 _ _ fact903 («conditional_rule.open-extension-scott» (X := (sp35)))
private theorem fact952 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic76 _ _ fact904 («conditional_rule.open-extension-b-space» (X := (sp35)))
private theorem fact953 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic76 _ _ fact905 («conditional_rule.open-extension-c-space» (X := (sp35)))
private theorem fact954 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic76 _ _ fact906 («conditional_rule.open-extension-core-compact» (X := (sp35)))
private theorem fact955 : CompactSpace (sp13) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp35)))
private theorem fact956 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic76 _ _ fact908 («conditional_rule.open-extension-locally-compact» (X := (sp35)))
private theorem fact957 : ¬(PrespectralSpace (sp13)) :=
  propLogic76 _ _ fact909 («conditional_rule.open-extension-compact-open-basis» (X := (sp35)))
private theorem fact958 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic76 _ _ fact910 («conditional_rule.open-extension-coherent» (X := (sp35)))
private theorem fact959 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic76 _ _ fact911 («conditional_rule.open-extension-noetherian» (X := (sp35)))
private theorem fact960 : ¬(ZeroDimensionalSpace (sp13)) :=
  have h2274 : Nonempty TopologyByExample.Telophase := inferInstance
  let : Nonempty TopologyByExample.Telophase := h2274
  have h2275 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2275
  have h2273 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2273
  have _h2272 : Nonempty (sp35) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact961 : ¬(Finite (sp13)) :=
  propLogic76 _ _ fact913 («conditional_rule.open-extension-finite» (X := (sp35)))
private theorem fact962 : ¬(Countable (sp13)) :=
  propLogic76 _ _ fact914 («conditional_rule.open-extension-countable» (X := (sp35)))
private theorem fact963 : FirstCountableTopology (sp13) :=
  propLogic71 _ _ fact915 («conditional_rule.open-extension-first-countable» (X := (sp35)))
private theorem fact964 : SecondCountableTopology (sp13) :=
  propLogic71 _ _ fact916 («conditional_rule.open-extension-second-countable» (X := (sp35)))
private theorem fact965 : BaireSpace (sp13) :=
  propLogic71 _ _ fact917 («conditional_rule.open-extension-baire» (X := (sp35)))
private theorem fact966 : T0Space (sp13) :=
  propLogic71 _ _ fact918 («conditional_rule.open-extension-t0» (X := (sp35)))
private theorem fact967 : TopologyByExample.TDSpace (sp27) :=
  propLogic71 _ _ fact36 («conditional_rule.closed-extension-t-d» (X := (sp50)))
private theorem fact968 : ¬(T1Space (sp27)) :=
  have h2294 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2294
  have h2295 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2294
    exact (inferInstance))
  let : Nonempty Bool := h2295
  have h2293 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2294
    let h_nonempty := h2295
    exact (inferInstance))
  let : Nonempty (sp66) := h2293
  have h2296 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2296
  have _h2292 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp50)))
private theorem fact969 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have h2301 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2301
  have h2302 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2301
    exact (inferInstance))
  let : Nonempty Bool := h2302
  have h2300 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2301
    let h_nonempty := h2302
    exact (inferInstance))
  let : Nonempty (sp66) := h2300
  have h2303 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2303
  have _h2299 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp50)))
private theorem fact970 : ¬(T2Space (sp27)) :=
  have h2308 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2308
  have h2309 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2308
    exact (inferInstance))
  let : Nonempty Bool := h2309
  have h2307 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2308
    let h_nonempty := h2309
    exact (inferInstance))
  let : Nonempty (sp66) := h2307
  have h2310 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2310
  have _h2306 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp50)))
private theorem fact971 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic76 _ _ fact44 («conditional_rule.closed-extension-d-space» (X := (sp50)))
private theorem fact972 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic76 _ _ fact46 («conditional_rule.closed-extension-well-filtered» (X := (sp50)))
private theorem fact973 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic76 _ _ fact48 («conditional_rule.closed-extension-sober» (X := (sp50)))
private theorem fact974 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic93 _ _ fact162 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp50)))
private theorem fact975 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic94 _ _ _ fact163 («conditional_rule.closed-extension-scott» (X := (sp50)))
private theorem fact976 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic76 _ _ fact164 («conditional_rule.closed-extension-b-space» (X := (sp50)))
private theorem fact977 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic76 _ _ fact165 («conditional_rule.closed-extension-c-space» (X := (sp50)))
private theorem fact978 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic71 _ _ fact54 («conditional_rule.closed-extension-core-compact» (X := (sp50)))
private theorem fact979 : ¬(CompactSpace (sp27)) :=
  propLogic76 _ _ fact56 («conditional_rule.closed-extension-compact» (X := (sp50)))
private theorem fact980 : LocallyCompactSpace (sp27) :=
  propLogic71 _ _ fact58 («conditional_rule.closed-extension-locally-compact» (X := (sp50)))
private theorem fact981 : ¬(PrespectralSpace (sp27)) :=
  propLogic76 _ _ fact166 («conditional_rule.closed-extension-compact-open-basis» (X := (sp50)))
private theorem fact982 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic76 _ _ fact61 («conditional_rule.closed-extension-coherent» (X := (sp50)))
private theorem fact983 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic76 _ _ fact167 («conditional_rule.closed-extension-noetherian» (X := (sp50)))
private theorem fact984 : ¬(ZeroDimensionalSpace (sp27)) :=
  have h2341 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2341
  have h2342 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2341
    exact (inferInstance))
  let : Nonempty Bool := h2342
  have h2340 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2341
    let h_nonempty := h2342
    exact (inferInstance))
  let : Nonempty (sp66) := h2340
  have h2343 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  let : Nonempty TopologyByExample.NatUpperSpace := h2343
  have _h2339 : Nonempty (sp50) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp50)))
private theorem fact985 : ¬(Finite (sp27)) :=
  propLogic76 _ _ fact169 («conditional_rule.closed-extension-finite» (X := (sp50)))
private theorem fact986 : ¬(Countable (sp27)) :=
  propLogic76 _ _ fact170 («conditional_rule.closed-extension-countable» (X := (sp50)))
private theorem fact987 : FirstCountableTopology (sp27) :=
  propLogic71 _ _ fact172 («conditional_rule.closed-extension-first-countable» (X := (sp50)))
private theorem fact988 : SecondCountableTopology (sp27) :=
  propLogic71 _ _ fact174 («conditional_rule.closed-extension-second-countable» (X := (sp50)))
private theorem fact989 : BaireSpace (sp27) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp50)))
private theorem fact990 : T0Space (sp27) :=
  propLogic71 _ _ fact71 («conditional_rule.closed-extension-t0» (X := (sp50)))
private theorem fact991 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic76 _ _ fact175 («conditional_rule.closed-extension-t-d» (X := (sp32)))
private theorem fact992 : ¬(T1Space (sp10)) :=
  have h2362 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2362
  have h2363 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2362
    exact (inferInstance))
  let : Nonempty Bool := h2363
  have h2361 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2362
    let h_nonempty := h2363
    exact (inferInstance))
  let : Nonempty (sp66) := h2361
  have _h2360 : Nonempty (sp32) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact993 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have h2368 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2368
  have h2369 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2368
    exact (inferInstance))
  let : Nonempty Bool := h2369
  have h2367 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2368
    let h_nonempty := h2369
    exact (inferInstance))
  let : Nonempty (sp66) := h2367
  have _h2366 : Nonempty (sp32) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact994 : ¬(T2Space (sp10)) :=
  have h2374 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2374
  have h2375 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2374
    exact (inferInstance))
  let : Nonempty Bool := h2375
  have h2373 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2374
    let h_nonempty := h2375
    exact (inferInstance))
  let : Nonempty (sp66) := h2373
  have _h2372 : Nonempty (sp32) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact995 : TopologyByExample.DSpace (sp10) :=
  propLogic71 _ _ fact179 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact996 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic76 _ _ fact180 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact997 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic76 _ _ fact181 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact998 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic93 _ _ fact182 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact999 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic94 _ _ _ fact183 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic76 _ _ fact184 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1001 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic76 _ _ fact185 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1002 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic71 _ _ fact186 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1003 : ¬(CompactSpace (sp10)) :=
  propLogic76 _ _ fact187 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1004 : LocallyCompactSpace (sp10) :=
  propLogic71 _ _ fact188 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1005 : ¬(PrespectralSpace (sp10)) :=
  propLogic76 _ _ fact189 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1006 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic76 _ _ fact190 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1007 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic76 _ _ fact191 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1008 : ¬(ZeroDimensionalSpace (sp10)) :=
  have h2406 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2406
  have h2407 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2406
    exact (inferInstance))
  let : Nonempty Bool := h2407
  have h2405 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2406
    let h_nonempty := h2407
    exact (inferInstance))
  let : Nonempty (sp66) := h2405
  have _h2404 : Nonempty (sp32) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1009 : ¬(Finite (sp10)) :=
  propLogic76 _ _ fact193 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1010 : ¬(Countable (sp10)) :=
  propLogic76 _ _ fact194 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1011 : FirstCountableTopology (sp10) :=
  propLogic71 _ _ fact195 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1012 : SecondCountableTopology (sp10) :=
  propLogic71 _ _ fact196 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1013 : BaireSpace (sp10) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1014 : T0Space (sp10) :=
  propLogic71 _ _ fact198 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1015 : ¬(TopologyByExample.TDSpace (sp48)) :=
  have h2423 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2423
  have h2424 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2423
    exact (inferInstance))
  let : Nonempty Bool := h2424
  have _h2422 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2423
    let h_nonempty := h2424
    exact (inferInstance))
  have _h2425 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared03.fact553 («conditional_rule.product-t-d» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1016 : ¬(T1Space (sp48)) :=
  have h2429 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2429
  have h2430 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2429
    exact (inferInstance))
  let : Nonempty Bool := h2430
  have _h2428 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2429
    let h_nonempty := h2430
    exact (inferInstance))
  have _h2431 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic41 _ _ _ Shared01.fact606 («conditional_rule.product-t1» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1017 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have h2435 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2435
  have h2436 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2435
    exact (inferInstance))
  let : Nonempty Bool := h2436
  have _h2434 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2435
    let h_nonempty := h2436
    exact (inferInstance))
  have _h2437 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic48 _ _ _ Shared01.fact134 («conditional_rule.product-kc-space-factors» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1018 : ¬(T2Space (sp48)) :=
  have h2441 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2441
  have h2442 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2441
    exact (inferInstance))
  let : Nonempty Bool := h2442
  have _h2440 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2441
    let h_nonempty := h2442
    exact (inferInstance))
  have _h2443 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact138 («conditional_rule.product-t2» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1019 : TopologyByExample.DSpace (sp48) :=
  propLogic11 _ _ _ Shared01.fact131 Shared03.fact563 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1020 : TopologyByExample.SoberSpace (sp48) :=
  propLogic11 _ _ _ Shared01.fact136 Shared03.fact564 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1021 : TopologyByExample.WellFilteredSpace (sp48) :=
  propLogic4 _ _ fact1020 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp48)))
private theorem fact1022 : ¬(AlexandrovDiscrete (sp48)) :=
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
  have _h2455 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact115 («conditional_rule.product-alexandrov» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1023 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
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
  have _h2461 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic47 _ _ _ _ _ Shared01.fact135 («conditional_rule.product-scott-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1024 : ¬(TopologyByExample.BSpace (sp48)) :=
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
  have _h2467 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact114 («conditional_rule.product-b-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1025 : ¬(TopologyByExample.CSpace (sp48)) :=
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
  have _h2473 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact120 («conditional_rule.product-c-space» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1026 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic11 _ _ _ Shared01.fact128 Shared03.fact581 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1027 : ¬(CompactSpace (sp48)) :=
  have h2479 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2479
  have h2480 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2479
    exact (inferInstance))
  let : Nonempty Bool := h2480
  have _h2478 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2479
    let h_nonempty := h2480
    exact (inferInstance))
  have _h2481 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact124 («conditional_rule.product-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1028 : LocallyCompactSpace (sp48) :=
  propLogic11 _ _ _ Shared01.fact127 Shared03.fact562 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1029 : ¬(PrespectralSpace (sp48)) :=
  have h2487 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2487
  have h2488 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2487
    exact (inferInstance))
  let : Nonempty Bool := h2488
  have _h2486 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2487
    let h_nonempty := h2488
    exact (inferInstance))
  have _h2489 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact113 («conditional_rule.product-compact-open-basis» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1030 : ¬(TopologyByExample.CoherentSpace (sp48)) :=
  have h2493 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2493
  have h2494 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2493
    exact (inferInstance))
  let : Nonempty Bool := h2494
  have _h2492 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2493
    let h_nonempty := h2494
    exact (inferInstance))
  have _h2495 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic59 _ _ _ _ _ Shared01.fact121 («conditional_rule.product-coherent-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1031 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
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
  have _h2501 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact132 («conditional_rule.product-noetherian» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1032 : ¬(ZeroDimensionalSpace (sp48)) :=
  have h2505 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2505
  have h2506 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2505
    exact (inferInstance))
  let : Nonempty Bool := h2506
  have _h2504 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2505
    let h_nonempty := h2506
    exact (inferInstance))
  have _h2507 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact139 («conditional_rule.product-zero-dimensional» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1033 : ¬(Finite (sp48)) :=
  have h2511 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2511
  have h2512 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2511
    exact (inferInstance))
  let : Nonempty Bool := h2512
  have _h2510 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2511
    let h_nonempty := h2512
    exact (inferInstance))
  have _h2513 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact133 («conditional_rule.product-finite» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1034 : ¬(Countable (sp48)) :=
  have h2517 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2517
  have h2518 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2517
    exact (inferInstance))
  let : Nonempty Bool := h2518
  have _h2516 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2517
    let h_nonempty := h2518
    exact (inferInstance))
  have _h2519 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic44 _ _ _ Shared01.fact130 («conditional_rule.product-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1035 : FirstCountableTopology (sp48) :=
  propLogic11 _ _ _ fact171 Shared03.fact594 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1036 : SecondCountableTopology (sp48) :=
  propLogic11 _ _ _ fact173 Shared03.fact593 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1037 : BaireSpace (sp48) :=
  have h2527 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2527
  have h2528 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2527
    exact (inferInstance))
  let : Nonempty Bool := h2528
  have _h2526 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2527
    let h_nonempty := h2528
    exact (inferInstance))
  have _h2529 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  propLogic42 _ _ _ _ _ _ _ Shared01.fact117 Shared03.fact562 Shared03.fact565 («conditional_rule.product-baire-transfers» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1038 : T0Space (sp48) :=
  propLogic11 _ _ _ Shared01.fact137 Shared03.fact552 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp66)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1039 : TopologyByExample.TDSpace (sp52) :=
  propLogic26 _ _ Shared01.fact119 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1040 : ¬(T1Space (sp52)) :=
  have h2537 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2537
  have h2538 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2537
    exact (inferInstance))
  let : Nonempty Bool := h2538
  have _h2536 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2537
    let h_nonempty := h2538
    exact (inferInstance))
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1041 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have h2542 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2542
  have h2543 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2542
    exact (inferInstance))
  let : Nonempty Bool := h2543
  have _h2541 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2542
    let h_nonempty := h2543
    exact (inferInstance))
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1042 : ¬(T2Space (sp52)) :=
  have h2547 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2547
  have h2548 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2547
    exact (inferInstance))
  let : Nonempty Bool := h2548
  have _h2546 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2547
    let h_nonempty := h2548
    exact (inferInstance))
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1043 : TopologyByExample.DSpace (sp52) :=
  propLogic26 _ _ Shared01.fact131 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1044 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic26 _ _ fact11 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1045 : TopologyByExample.SoberSpace (sp52) :=
  propLogic26 _ _ Shared01.fact136 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1046 : ¬(AlexandrovDiscrete (sp52)) :=
  propLogic30 _ _ Shared01.fact115 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1047 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  propLogic95 _ _ _ Shared01.fact135 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1048 : ¬(TopologyByExample.BSpace (sp52)) :=
  propLogic37 _ _ Shared01.fact114 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1049 : ¬(TopologyByExample.CSpace (sp52)) :=
  propLogic37 _ _ Shared01.fact120 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1050 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic26 _ _ Shared01.fact128 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1051 : ¬(CompactSpace (sp52)) :=
  propLogic37 _ _ Shared01.fact124 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1052 : LocallyCompactSpace (sp52) :=
  propLogic26 _ _ Shared01.fact127 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1053 : ¬(PrespectralSpace (sp52)) :=
  propLogic37 _ _ Shared01.fact113 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1054 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  propLogic37 _ _ Shared01.fact121 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1055 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  propLogic37 _ _ Shared01.fact132 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1056 : ¬(ZeroDimensionalSpace (sp52)) :=
  have h2578 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h2578
  have h2579 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h2578
    exact (inferInstance))
  let : Nonempty Bool := h2579
  have _h2577 : Nonempty (sp66) := (by
    let I := Bool
    let h_nontrivial := h2578
    let h_nonempty := h2579
    exact (inferInstance))
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1057 : ¬(Finite (sp52)) :=
  propLogic37 _ _ Shared01.fact133 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1058 : ¬(Countable (sp52)) :=
  propLogic37 _ _ Shared01.fact130 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1059 : FirstCountableTopology (sp52) :=
  propLogic26 _ _ fact171 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1060 : SecondCountableTopology (sp52) :=
  propLogic26 _ _ fact173 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1061 : BaireSpace (sp52) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1062 : T0Space (sp52) :=
  propLogic26 _ _ Shared01.fact137 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1063 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic76 _ _ fact247 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact1064 : ¬(T1Space (sp0)) :=
  have h2599 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2599
  have h2598 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2599
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2598
  have h2600 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2600
  have h2597 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2597
  have _h2596 : Nonempty (sp9) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1065 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have h2606 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2606
  have h2605 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2606
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2605
  have h2607 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2607
  have h2604 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2604
  have _h2603 : Nonempty (sp9) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1066 : ¬(T2Space (sp0)) :=
  have h2613 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2613
  have h2612 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2613
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2612
  have h2614 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2614
  have h2611 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2611
  have _h2610 : Nonempty (sp9) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1067 : TopologyByExample.DSpace (sp0) :=
  propLogic71 _ _ fact252 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1068 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic76 _ _ fact253 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1069 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic76 _ _ fact254 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1070 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic93 _ _ fact255 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1071 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic94 _ _ _ fact256 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1072 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic76 _ _ fact257 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1073 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic76 _ _ fact258 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1074 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic71 _ _ fact260 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1075 : ¬(CompactSpace (sp0)) :=
  propLogic76 _ _ fact262 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1076 : LocallyCompactSpace (sp0) :=
  propLogic71 _ _ fact264 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1077 : PrespectralSpace (sp0) :=
  propLogic71 _ _ fact266 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1078 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic76 _ _ fact268 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1079 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic76 _ _ fact270 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1080 : ¬(ZeroDimensionalSpace (sp0)) :=
  have h2646 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2646
  have h2645 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2646
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2645
  have h2647 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2647
  have h2644 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2644
  have _h2643 : Nonempty (sp9) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1081 : ¬(Finite (sp0)) :=
  propLogic76 _ _ fact272 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1082 : ¬(Countable (sp0)) :=
  propLogic76 _ _ fact274 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1083 : FirstCountableTopology (sp0) :=
  propLogic71 _ _ fact276 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1084 : SecondCountableTopology (sp0) :=
  propLogic71 _ _ fact278 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1085 : BaireSpace (sp0) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1086 : T0Space (sp0) :=
  propLogic71 _ _ fact281 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1087 : TopologyByExample.TDSpace (sp12) :=
  propLogic71 _ _ fact282 («conditional_rule.closed-extension-t-d» (X := (sp36)))
private theorem fact1088 : ¬(T1Space (sp12)) :=
  have h2665 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2665
  have _h2664 : Nonempty (sp36) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp36)))
private theorem fact1089 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have h2669 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2669
  have _h2668 : Nonempty (sp36) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp36)))
private theorem fact1090 : ¬(T2Space (sp12)) :=
  have h2673 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2673
  have _h2672 : Nonempty (sp36) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp36)))
private theorem fact1091 : TopologyByExample.DSpace (sp12) :=
  propLogic71 _ _ fact286 («conditional_rule.closed-extension-d-space» (X := (sp36)))
private theorem fact1092 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic76 _ _ fact287 («conditional_rule.closed-extension-well-filtered» (X := (sp36)))
private theorem fact1093 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic76 _ _ fact288 («conditional_rule.closed-extension-sober» (X := (sp36)))
private theorem fact1094 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic93 _ _ fact289 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp36)))
private theorem fact1095 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic94 _ _ _ fact290 («conditional_rule.closed-extension-scott» (X := (sp36)))
private theorem fact1096 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic76 _ _ fact291 («conditional_rule.closed-extension-b-space» (X := (sp36)))
private theorem fact1097 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic76 _ _ fact292 («conditional_rule.closed-extension-c-space» (X := (sp36)))
private theorem fact1098 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic71 _ _ fact293 («conditional_rule.closed-extension-core-compact» (X := (sp36)))
private theorem fact1099 : ¬(CompactSpace (sp12)) :=
  propLogic76 _ _ fact294 («conditional_rule.closed-extension-compact» (X := (sp36)))
private theorem fact1100 : LocallyCompactSpace (sp12) :=
  propLogic71 _ _ fact295 («conditional_rule.closed-extension-locally-compact» (X := (sp36)))
private theorem fact1101 : PrespectralSpace (sp12) :=
  propLogic71 _ _ fact296 («conditional_rule.closed-extension-compact-open-basis» (X := (sp36)))
private theorem fact1102 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic76 _ _ fact297 («conditional_rule.closed-extension-coherent» (X := (sp36)))
private theorem fact1103 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic76 _ _ fact298 («conditional_rule.closed-extension-noetherian» (X := (sp36)))
private theorem fact1104 : ¬(ZeroDimensionalSpace (sp12)) :=
  have h2703 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h2703
  have _h2702 : Nonempty (sp36) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp36)))
private theorem fact1105 : ¬(Finite (sp12)) :=
  propLogic76 _ _ fact300 («conditional_rule.closed-extension-finite» (X := (sp36)))
private theorem fact1106 : ¬(Countable (sp12)) :=
  propLogic76 _ _ fact301 («conditional_rule.closed-extension-countable» (X := (sp36)))
private theorem fact1107 : FirstCountableTopology (sp12) :=
  propLogic71 _ _ fact302 («conditional_rule.closed-extension-first-countable» (X := (sp36)))
private theorem fact1108 : SecondCountableTopology (sp12) :=
  propLogic71 _ _ fact303 («conditional_rule.closed-extension-second-countable» (X := (sp36)))
private theorem fact1109 : BaireSpace (sp12) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp36)))
private theorem fact1110 : T0Space (sp12) :=
  propLogic71 _ _ fact305 («conditional_rule.closed-extension-t0» (X := (sp36)))
private theorem fact1111 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic66 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1112 : ¬(T1Space (sp24)) :=
  propLogic66 _ _ _ Shared01.fact606 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1113 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic66 _ _ _ Shared01.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1114 : ¬(T2Space (sp24)) :=
  propLogic66 _ _ _ Shared01.fact743 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1115 : TopologyByExample.DSpace (sp24) :=
  propLogic64 _ _ _ Shared03.fact563 fact251 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1116 : TopologyByExample.SoberSpace (sp49) :=
  propLogic25 _ _ _ Shared03.fact177 Shared03.fact697 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1117 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic4 _ _ fact1116 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1118 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic64 _ _ _ Shared03.fact565 fact1117 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1119 : TopologyByExample.SoberSpace (sp24) :=
  propLogic64 _ _ _ Shared03.fact564 fact1116 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1120 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic66 _ _ _ Shared03.fact554 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1121 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2739 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h2740 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic81 _ _ _ _ _ Shared03.fact683 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1122 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic65 _ _ _ fact1121 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1123 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2745 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h2746 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact656 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1124 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic65 _ _ _ fact1123 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1125 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2751 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h2752 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact655 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1126 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic65 _ _ _ fact1125 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1127 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic64 _ _ _ Shared03.fact581 fact259 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1128 : ¬(CompactSpace (sp24)) :=
  propLogic65 _ _ _ fact261 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1129 : LocallyCompactSpace (sp24) :=
  propLogic64 _ _ _ Shared03.fact562 fact263 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1130 : PrespectralSpace (sp24) :=
  propLogic64 _ _ _ Shared03.fact577 fact265 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1131 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic65 _ _ _ fact267 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1132 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic65 _ _ _ fact269 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1133 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic66 _ _ _ Shared01.fact747 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1134 : ¬(Finite (sp24)) :=
  propLogic66 _ _ _ Shared01.fact725 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1135 : ¬(Countable (sp24)) :=
  propLogic65 _ _ _ fact273 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1136 : FirstCountableTopology (sp24) :=
  propLogic64 _ _ _ Shared03.fact594 fact275 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1137 : SecondCountableTopology (sp24) :=
  propLogic64 _ _ _ Shared03.fact593 fact277 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1138 : BaireSpace (sp49) :=
  have _h2779 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h2780 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic53 _ _ _ _ _ _ _ Shared03.fact152 Shared03.fact666 Shared03.fact698 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1139 : BaireSpace (sp24) :=
  propLogic64 _ _ _ Shared00.fact131 fact1138 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1140 : T0Space (sp24) :=
  propLogic64 _ _ _ Shared03.fact552 fact280 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp49)))
private theorem fact1141 : TopologyByExample.TDSpace (sp49) :=
  propLogic25 _ _ _ Shared03.fact180 Shared03.fact687 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1142 : ¬(T1Space (sp49)) :=
  have _h2788 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h2789 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic55 _ _ _ Shared03.fact182 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1143 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2792 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h2793 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic56 _ _ _ Shared03.fact678 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1144 : ¬(T2Space (sp49)) :=
  have _h2796 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h2797 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact691 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1145 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2800 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h2801 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact653 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1146 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2804 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h2805 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact651 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1147 : ¬(Finite (sp49)) :=
  have _h2808 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  have _h2809 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  propLogic57 _ _ _ Shared03.fact673 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1148 : TopologyByExample.TDSpace (sp55) :=
  propLogic63 _ _ _ fact308 Shared02.fact302 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1149 : ¬(T1Space (sp55)) :=
  propLogic41 _ _ _ Shared03.fact1164 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1150 : ¬(TopologyByExample.KCSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact1150 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1151 : ¬(T2Space (sp55)) :=
  propLogic41 _ _ _ Shared03.fact1166 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1152 : ¬(TopologyByExample.DSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact1144 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1153 : ¬(TopologyByExample.WellFilteredSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact1159 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1154 : ¬(TopologyByExample.SoberSpace (sp55)) :=
  propLogic41 _ _ _ Shared03.fact1160 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1155 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic44 _ _ _ fact318 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1156 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic44 _ _ _ fact320 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1157 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic44 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1158 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic44 _ _ _ fact325 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1159 : ¬(TopologyByExample.CoreCompactSpace (sp55)) :=
  propLogic44 _ _ _ fact330 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1160 : ¬(CompactSpace (sp55)) :=
  propLogic44 _ _ _ fact334 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1161 : ¬(LocallyCompactSpace (sp55)) :=
  propLogic44 _ _ _ fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1162 : ¬(PrespectralSpace (sp55)) :=
  propLogic44 _ _ _ fact337 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1163 : TopologyByExample.CoherentSpace (sp55) :=
  propLogic63 _ _ _ fact340 Shared03.fact1134 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1164 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic44 _ _ _ fact342 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1165 : ¬(ZeroDimensionalSpace (sp55)) :=
  propLogic44 _ _ _ fact345 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1166 : ¬(Finite (sp55)) :=
  propLogic44 _ _ _ fact349 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1167 : ¬(Countable (sp55)) :=
  propLogic44 _ _ _ fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1168 : FirstCountableTopology (sp55) :=
  propLogic63 _ _ _ fact355 Shared03.fact1148 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1169 : SecondCountableTopology (sp55) :=
  propLogic63 _ _ _ fact354 Shared03.fact1156 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1170 : BaireSpace (sp55) :=
  propLogic63 _ _ _ fact891 Shared03.fact1130 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1171 : T0Space (sp55) :=
  propLogic63 _ _ _ fact359 Shared03.fact1158 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1172 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic76 _ _ fact361 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1173 : ¬(T1Space (sp18)) :=
  have h2865 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2865
  have h2864 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2865
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2864
  have h2866 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2866
  have h2863 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2863
  have _h2862 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1174 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have h2872 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2872
  have h2871 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2872
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2871
  have h2873 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2873
  have h2870 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2870
  have _h2869 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1175 : ¬(T2Space (sp18)) :=
  have h2879 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2879
  have h2878 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2879
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2878
  have h2880 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2880
  have h2877 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2877
  have _h2876 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1176 : TopologyByExample.DSpace (sp18) :=
  propLogic71 _ _ fact366 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1177 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic76 _ _ fact367 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1178 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic76 _ _ fact368 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1179 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic93 _ _ fact369 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1180 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic94 _ _ _ fact370 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1181 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic76 _ _ fact371 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1182 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic76 _ _ fact372 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1183 : ¬(TopologyByExample.CoreCompactSpace (sp18)) :=
  propLogic76 _ _ fact373 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1184 : ¬(CompactSpace (sp18)) :=
  propLogic76 _ _ fact374 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1185 : ¬(LocallyCompactSpace (sp18)) :=
  propLogic76 _ _ fact375 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1186 : ¬(PrespectralSpace (sp18)) :=
  propLogic76 _ _ fact376 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1187 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic71 _ _ fact377 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1188 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic76 _ _ fact378 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1189 : ¬(ZeroDimensionalSpace (sp18)) :=
  have h2912 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2912
  have h2911 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2912
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2911
  have h2913 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h2913
  have h2910 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2910
  have _h2909 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1190 : ¬(Finite (sp18)) :=
  propLogic76 _ _ fact380 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1191 : ¬(Countable (sp18)) :=
  propLogic76 _ _ fact381 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1192 : FirstCountableTopology (sp18) :=
  propLogic71 _ _ fact382 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1193 : SecondCountableTopology (sp18) :=
  propLogic71 _ _ fact383 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1194 : BaireSpace (sp18) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1195 : T0Space (sp18) :=
  propLogic71 _ _ fact385 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1196 : TopologyByExample.TDSpace (sp45) :=
  propLogic71 _ _ fact410 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1197 : ¬(T1Space (sp45)) :=
  have h2932 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2932
  have h2931 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2932
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2931
  have _h2930 : Nonempty (sp64) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1198 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have h2937 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2937
  have h2936 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2937
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2936
  have _h2935 : Nonempty (sp64) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1199 : ¬(T2Space (sp45)) :=
  have h2942 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2942
  have h2941 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2942
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2941
  have _h2940 : Nonempty (sp64) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1200 : TopologyByExample.DSpace (sp45) :=
  propLogic71 _ _ fact414 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1201 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic76 _ _ fact415 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1202 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic76 _ _ fact416 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1203 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic93 _ _ fact417 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1204 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic94 _ _ _ fact418 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1205 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic76 _ _ fact419 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1206 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic76 _ _ fact420 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1207 : ¬(TopologyByExample.CoreCompactSpace (sp45)) :=
  propLogic76 _ _ fact421 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1208 : ¬(CompactSpace (sp45)) :=
  propLogic76 _ _ fact422 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1209 : ¬(LocallyCompactSpace (sp45)) :=
  propLogic76 _ _ fact423 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1210 : ¬(PrespectralSpace (sp45)) :=
  propLogic76 _ _ fact424 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1211 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic71 _ _ fact425 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1212 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic76 _ _ fact426 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1213 : ¬(ZeroDimensionalSpace (sp45)) :=
  have h2973 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2973
  have h2972 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2973
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h2972
  have _h2971 : Nonempty (sp64) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1214 : ¬(Finite (sp45)) :=
  propLogic76 _ _ fact428 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1215 : ¬(Countable (sp45)) :=
  propLogic76 _ _ fact429 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1216 : FirstCountableTopology (sp45) :=
  propLogic71 _ _ fact430 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1217 : SecondCountableTopology (sp45) :=
  propLogic71 _ _ fact431 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1218 : BaireSpace (sp45) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1219 : T0Space (sp45) :=
  propLogic71 _ _ fact433 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1220 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic41 _ _ _ Shared03.fact553 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1221 : ¬(T1Space (sp58)) :=
  propLogic41 _ _ _ Shared01.fact606 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1222 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic41 _ _ _ Shared01.fact729 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1223 : ¬(T2Space (sp58)) :=
  propLogic41 _ _ _ Shared01.fact743 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1224 : TopologyByExample.DSpace (sp58) :=
  propLogic63 _ _ _ fact365 Shared03.fact563 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1225 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic63 _ _ _ fact899 Shared03.fact565 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1226 : TopologyByExample.SoberSpace (sp58) :=
  propLogic63 _ _ _ fact329 Shared03.fact564 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1227 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic44 _ _ _ fact318 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1228 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic44 _ _ _ fact320 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1229 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic44 _ _ _ fact326 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1230 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic44 _ _ _ fact325 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1231 : ¬(TopologyByExample.CoreCompactSpace (sp58)) :=
  propLogic44 _ _ _ fact330 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1232 : ¬(CompactSpace (sp58)) :=
  propLogic44 _ _ _ fact334 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1233 : ¬(LocallyCompactSpace (sp58)) :=
  propLogic44 _ _ _ fact324 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1234 : ¬(PrespectralSpace (sp58)) :=
  propLogic44 _ _ _ fact337 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1235 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic63 _ _ _ fact340 Shared03.fact1038 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1236 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic44 _ _ _ fact342 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1237 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic44 _ _ _ fact345 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1238 : ¬(Finite (sp58)) :=
  propLogic44 _ _ _ fact349 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1239 : ¬(Countable (sp58)) :=
  propLogic44 _ _ _ fact352 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1240 : FirstCountableTopology (sp58) :=
  propLogic63 _ _ _ fact355 Shared03.fact594 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1241 : SecondCountableTopology (sp58) :=
  propLogic63 _ _ _ fact354 Shared03.fact593 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1242 : BaireSpace (sp58) :=
  propLogic63 _ _ _ fact891 Shared00.fact131 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1243 : T0Space (sp58) :=
  propLogic63 _ _ _ fact359 Shared03.fact552 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1244 : TopologyByExample.TDSpace (sp31) :=
  propLogic71 _ _ fact1148 («conditional_rule.open-extension-t-d» (X := (sp55)))
private theorem fact1245 : ¬(T1Space (sp31)) :=
  have h3039 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3039
  have _h3038 : Nonempty (sp55) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1246 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have h3043 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3043
  have _h3042 : Nonempty (sp55) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1247 : ¬(T2Space (sp31)) :=
  have h3047 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3047
  have _h3046 : Nonempty (sp55) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1248 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic76 _ _ fact1152 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1249 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic76 _ _ fact1153 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1250 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic76 _ _ fact1154 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1251 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic76 _ _ fact1155 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1252 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic76 _ _ fact1156 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1253 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic76 _ _ fact1157 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1254 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic76 _ _ fact1158 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1255 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic76 _ _ fact1159 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1256 : CompactSpace (sp31) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1257 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic76 _ _ fact1161 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1258 : ¬(PrespectralSpace (sp31)) :=
  propLogic76 _ _ fact1162 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1259 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic71 _ _ fact1163 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1260 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic76 _ _ fact1164 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1261 : ¬(ZeroDimensionalSpace (sp31)) :=
  have h3077 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3077
  have _h3076 : Nonempty (sp55) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1262 : ¬(Finite (sp31)) :=
  propLogic76 _ _ fact1166 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1263 : ¬(Countable (sp31)) :=
  propLogic76 _ _ fact1167 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1264 : FirstCountableTopology (sp31) :=
  propLogic71 _ _ fact1168 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1265 : SecondCountableTopology (sp31) :=
  propLogic71 _ _ fact1169 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1266 : BaireSpace (sp31) :=
  propLogic71 _ _ fact1170 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1267 : T0Space (sp31) :=
  propLogic71 _ _ fact1171 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1268 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic37 _ _ fact458 («conditional_rule.closed-extension-t-d» (X := (sp20)))
private theorem fact1269 : ¬(T1Space (sp4)) :=
  propLogic1 _ _ fact1268 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1270 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic37 _ _ fact463 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact1271 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic0 _ _ fact1270 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1272 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp20)))
private theorem fact1273 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp20)) :=
  have h3107 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3107
  have h3106 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3107
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3106
  have h3108 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3108
  have h3105 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3105
  have _h3104 : Nonempty (sp41) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact1274 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic30 _ _ fact1273 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp20)))
private theorem fact1275 : ¬(T2Space (sp4)) :=
  propLogic19 _ _ _ fact1272 fact1274 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1276 : TopologyByExample.DSpace (sp4) :=
  propLogic26 _ _ fact462 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact1277 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic37 _ _ fact464 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact1278 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic30 _ _ fact465 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact1279 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic95 _ _ _ fact466 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact1280 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic37 _ _ fact467 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact1281 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic37 _ _ fact468 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact1282 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic37 _ _ fact469 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact1283 : CompactSpace (sp4) :=
  propLogic26 _ _ fact470 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact1284 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic37 _ _ fact471 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact1285 : ¬(PrespectralSpace (sp4)) :=
  propLogic37 _ _ fact472 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact1286 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic26 _ _ fact473 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact1287 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic37 _ _ fact474 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact1288 : LocallyPathConnectedSpace (sp4) :=
  propLogic28 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp20)))
private theorem fact1289 : LocallyConnectedSpace (sp4) :=
  propLogic3 _ _ fact1288 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp4)))
private theorem fact1290 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic15 _ _ _ fact1289 fact1278 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp4)))
private theorem fact1291 : ¬(Finite (sp4)) :=
  propLogic37 _ _ fact476 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact1292 : ¬(Countable (sp4)) :=
  propLogic37 _ _ fact477 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact1293 : FirstCountableTopology (sp4) :=
  propLogic26 _ _ fact478 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact1294 : SecondCountableTopology (sp4) :=
  propLogic26 _ _ fact479 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact1295 : BaireSpace (sp4) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact1296 : T0Space (sp4) :=
  propLogic26 _ _ fact481 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact1297 : TopologyByExample.TDSpace (sp22) :=
  propLogic26 _ _ fact482 («conditional_rule.closed-extension-t-d» (X := (sp47)))
private theorem fact1298 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp47)))
private theorem fact1299 : PreconnectedSpace (sp22) :=
  propLogic3 _ _ fact1298 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1300 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic28 _ («conditional_rule.closed-extension-isolated-point» (X := (sp47)))
private theorem fact1301 : PreconnectedSpace (sp47) :=
  propLogic28 _ («conditional_rule.open-extension-connected» (X := (sp64)))
private theorem fact1302 : ¬(TotallyDisconnectedSpace (sp64)) :=
  propLogic57 _ _ _ Shared01.fact81 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1303 : ¬(TopologyByExample.HasDispersionPoint (sp47)) :=
  propLogic110 _ _ fact1302 («conditional_rule.open-extension-dispersion-point» (X := (sp64)))
private theorem fact1304 : ¬(CompletelyNormalSpace (sp64)) :=
  propLogic57 _ _ _ Shared01.fact66 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact1305 : ¬(CompletelyNormalSpace (sp47)) :=
  propLogic76 _ _ fact1304 («conditional_rule.open-extension-completely-normal» (X := (sp64)))
private theorem fact1306 : ¬(TopologyByExample.BiconnectedSpace (sp47)) :=
  propLogic112 _ _ _ _ fact483 fact1303 fact1305 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp47)) (h1 := h1) (h3 := h3))
private theorem fact1307 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic90 _ _ _ fact1301 fact1306 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp47)))
private theorem fact1308 : ¬(Subsingleton (sp22)) :=
  propLogic1 _ _ fact1307 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1309 : ¬(T1Space (sp22)) :=
  propLogic40 _ _ _ _ fact1299 fact1300 fact1308 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1310 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic37 _ _ fact487 («conditional_rule.closed-extension-well-filtered» (X := (sp47)))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic0 _ _ fact1310 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1312 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp47)) :=
  have h3189 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3189
  have h3188 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3189
    exact (inferInstance))
  let : Nonempty (CofiniteTopology ℕ) := h3188
  have _h3187 : Nonempty (sp64) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp64)))
private theorem fact1313 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic30 _ _ fact1312 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp47)))
private theorem fact1314 : ¬(T2Space (sp22)) :=
  propLogic19 _ _ _ fact1298 fact1313 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1315 : TopologyByExample.DSpace (sp22) :=
  propLogic26 _ _ fact486 («conditional_rule.closed-extension-d-space» (X := (sp47)))
private theorem fact1316 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic37 _ _ fact488 («conditional_rule.closed-extension-sober» (X := (sp47)))
private theorem fact1317 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic30 _ _ fact489 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp47)))
private theorem fact1318 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic95 _ _ _ fact490 («conditional_rule.closed-extension-scott» (X := (sp47)))
private theorem fact1319 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic37 _ _ fact491 («conditional_rule.closed-extension-b-space» (X := (sp47)))
private theorem fact1320 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic37 _ _ fact492 («conditional_rule.closed-extension-c-space» (X := (sp47)))
private theorem fact1321 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic37 _ _ fact493 («conditional_rule.closed-extension-core-compact» (X := (sp47)))
private theorem fact1322 : CompactSpace (sp22) :=
  propLogic26 _ _ fact494 («conditional_rule.closed-extension-compact» (X := (sp47)))
private theorem fact1323 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic37 _ _ fact495 («conditional_rule.closed-extension-locally-compact» (X := (sp47)))
private theorem fact1324 : ¬(PrespectralSpace (sp22)) :=
  propLogic37 _ _ fact496 («conditional_rule.closed-extension-compact-open-basis» (X := (sp47)))
private theorem fact1325 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic26 _ _ fact497 («conditional_rule.closed-extension-coherent» (X := (sp47)))
private theorem fact1326 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic37 _ _ fact498 («conditional_rule.closed-extension-noetherian» (X := (sp47)))
private theorem fact1327 : LocallyPathConnectedSpace (sp22) :=
  propLogic28 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp47)))
private theorem fact1328 : LocallyConnectedSpace (sp22) :=
  propLogic3 _ _ fact1327 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp22)))
private theorem fact1329 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic15 _ _ _ fact1328 fact1317 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp22)))
private theorem fact1330 : ¬(Finite (sp22)) :=
  propLogic37 _ _ fact500 («conditional_rule.closed-extension-finite» (X := (sp47)))
private theorem fact1331 : ¬(Countable (sp22)) :=
  propLogic37 _ _ fact501 («conditional_rule.closed-extension-countable» (X := (sp47)))
private theorem fact1332 : FirstCountableTopology (sp22) :=
  propLogic26 _ _ fact502 («conditional_rule.closed-extension-first-countable» (X := (sp47)))
private theorem fact1333 : SecondCountableTopology (sp22) :=
  propLogic26 _ _ fact503 («conditional_rule.closed-extension-second-countable» (X := (sp47)))
private theorem fact1334 : BaireSpace (sp22) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp47)))
private theorem fact1335 : T0Space (sp22) :=
  propLogic26 _ _ fact505 («conditional_rule.closed-extension-t0» (X := (sp47)))
private theorem fact1336 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic76 _ _ fact1220 («conditional_rule.open-extension-t-d» (X := (sp58)))
private theorem fact1337 : ¬(T1Space (sp37)) :=
  have h3239 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3239
  have _h3238 : Nonempty (sp58) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact1338 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have h3243 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3243
  have _h3242 : Nonempty (sp58) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact1339 : ¬(T2Space (sp37)) :=
  have h3247 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3247
  have _h3246 : Nonempty (sp58) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact1340 : TopologyByExample.DSpace (sp37) :=
  propLogic71 _ _ fact1224 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact1341 : TopologyByExample.WellFilteredSpace (sp37) :=
  propLogic71 _ _ fact1225 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact1342 : TopologyByExample.SoberSpace (sp37) :=
  propLogic71 _ _ fact1226 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact1343 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic76 _ _ fact1227 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact1344 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic76 _ _ fact1228 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact1345 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic76 _ _ fact1229 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact1346 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic76 _ _ fact1230 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact1347 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic76 _ _ fact1231 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact1348 : CompactSpace (sp37) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact1349 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic76 _ _ fact1233 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact1350 : ¬(PrespectralSpace (sp37)) :=
  propLogic76 _ _ fact1234 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact1351 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic71 _ _ fact1235 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact1352 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic76 _ _ fact1236 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact1353 : ¬(ZeroDimensionalSpace (sp37)) :=
  have h3277 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3277
  have _h3276 : Nonempty (sp58) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact1354 : ¬(Finite (sp37)) :=
  propLogic76 _ _ fact1238 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact1355 : ¬(Countable (sp37)) :=
  propLogic76 _ _ fact1239 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact1356 : FirstCountableTopology (sp37) :=
  propLogic71 _ _ fact1240 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact1357 : SecondCountableTopology (sp37) :=
  propLogic71 _ _ fact1241 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact1358 : BaireSpace (sp37) :=
  propLogic71 _ _ fact1242 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact1359 : T0Space (sp37) :=
  propLogic71 _ _ fact1243 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact1360 : TopologyByExample.TDSpace (sp62) :=
  propLogic71 _ _ fact308 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KTopology)))
private theorem fact1361 : TopologyByExample.UltraconnectedSpace (sp62) :=
  propLogic28 _ («conditional_rule.open-extension-ultraconnected» (X := (TopologyByExample.KTopology)))
private theorem fact1362 : ¬(LocallyPathConnectedSpace (sp62)) :=
  propLogic76 _ _ fact317 («conditional_rule.open-extension-locally-path-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1363 : ¬(IndiscreteTopology (sp62)) :=
  propLogic0 _ _ fact1362 (fun _ ↦ «conditional_rule.indiscrete-implies-locally-path-connected» (X := (sp62)))
private theorem fact1364 : ¬(R0Space (sp62)) :=
  propLogic10 _ _ _ fact1361 fact1363 (fun _ _ ↦ «conditional_rule.ultraconnected-r0-implies-indiscrete» (X := (sp62)))
private theorem fact1365 : ¬(T1Space (sp62)) :=
  propLogic1 _ _ fact1364 (fun _ ↦ «conditional_rule.t1-implies-r0» (X := (sp62)))
private theorem fact1366 : FirstCountableTopology (sp62) :=
  propLogic71 _ _ fact355 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1367 : WeaklyLocallyCompactSpace (sp62) :=
  propLogic28 _ («conditional_rule.open-extension-weakly-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1368 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KTopology) := TopologyByExample.KTopology.not_semiregularSpace
private theorem fact1369 : ¬(TopologyByExample.SemiregularSpace (sp62)) :=
  propLogic93 _ _ fact1368 («conditional_rule.open-extension-semiregular-subspace» (X := (TopologyByExample.KTopology)))
private theorem fact1370 : ¬(RegularSpace (sp62)) :=
  propLogic0 _ _ fact1369 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (sp62)))
private theorem fact1371 : ¬(T2Space (sp62)) :=
  propLogic86 _ _ _ fact1367 fact1370 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (sp62)))
private theorem fact1372 : ¬(TopologyByExample.UniqueSequentialLimitsSpace (sp62)) :=
  propLogic22 _ _ _ fact1366 fact1371 (fun _ _ ↦ «conditional_rule.first-countable-unique-sequential-limits-implies-t2» (X := (sp62)))
private theorem fact1373 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic0 _ _ fact1372 (fun _ ↦ «conditional_rule.kc-implies-unique-sequential-limits» (X := (sp62)))
private theorem fact1374 : TopologyByExample.DSpace (sp62) :=
  propLogic71 _ _ fact365 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KTopology)))
private theorem fact1375 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic71 _ _ fact899 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KTopology)))
private theorem fact1376 : TopologyByExample.SoberSpace (sp62) :=
  propLogic71 _ _ fact329 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KTopology)))
private theorem fact1377 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic76 _ _ fact318 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KTopology)))
private theorem fact1378 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic76 _ _ fact320 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KTopology)))
private theorem fact1379 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic76 _ _ fact326 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KTopology)))
private theorem fact1380 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic76 _ _ fact325 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KTopology)))
private theorem fact1381 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic76 _ _ fact330 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1382 : CompactSpace (sp62) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1383 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic76 _ _ fact324 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KTopology)))
private theorem fact1384 : ¬(PrespectralSpace (sp62)) :=
  propLogic76 _ _ fact337 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KTopology)))
private theorem fact1385 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic71 _ _ fact340 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KTopology)))
private theorem fact1386 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic76 _ _ fact342 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KTopology)))
private theorem fact1387 : PreconnectedSpace (sp62) :=
  propLogic28 _ («conditional_rule.open-extension-connected» (X := (TopologyByExample.KTopology)))
private theorem fact1388 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic22 _ _ _ fact1387 fact1363 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp62)))
private theorem fact1389 : ¬(Finite (sp62)) :=
  propLogic76 _ _ fact349 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KTopology)))
private theorem fact1390 : ¬(Countable (sp62)) :=
  propLogic76 _ _ fact352 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1391 : SecondCountableTopology (sp62) :=
  propLogic71 _ _ fact354 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KTopology)))
private theorem fact1392 : BaireSpace (sp62) :=
  propLogic71 _ _ fact891 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KTopology)))
private theorem fact1393 : T0Space (sp62) :=
  propLogic71 _ _ fact359 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KTopology)))
private theorem fact1394 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic76 _ _ fact524 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1395 : ¬(T1Space (sp1)) :=
  have h3361 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3361
  have _h3360 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1396 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have h3365 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3365
  have _h3364 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1397 : ¬(T2Space (sp1)) :=
  have h3369 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3369
  have _h3368 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1398 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic76 _ _ fact529 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1399 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic76 _ _ fact531 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1400 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic76 _ _ fact533 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1401 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic93 _ _ fact534 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1402 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic94 _ _ _ fact536 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1403 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic76 _ _ fact538 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1404 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic76 _ _ fact540 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1405 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic71 _ _ fact542 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1406 : ¬(CompactSpace (sp1)) :=
  propLogic76 _ _ fact544 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1407 : LocallyCompactSpace (sp1) :=
  propLogic71 _ _ fact546 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1408 : PrespectralSpace (sp1) :=
  propLogic71 _ _ fact548 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1409 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic71 _ _ fact550 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1410 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic76 _ _ fact552 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp1)) :=
  have h3399 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3399
  have _h3398 : Nonempty (sp14) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1412 : ¬(Finite (sp1)) :=
  propLogic76 _ _ fact554 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1413 : Countable (sp1) :=
  propLogic71 _ _ fact556 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1414 : FirstCountableTopology (sp1) :=
  propLogic71 _ _ fact558 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1415 : SecondCountableTopology (sp1) :=
  propLogic71 _ _ fact560 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1416 : BaireSpace (sp1) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1417 : T0Space (sp1) :=
  propLogic71 _ _ fact564 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1418 : TopologyByExample.TDSpace (sp17) :=
  propLogic71 _ _ fact565 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1419 : ¬(T1Space (sp17)) :=
  have h3417 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3417
  have _h3416 : Nonempty (sp40) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have h3421 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3421
  have _h3420 : Nonempty (sp40) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1421 : ¬(T2Space (sp17)) :=
  have h3425 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3425
  have _h3424 : Nonempty (sp40) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1422 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic76 _ _ fact528 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1423 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic76 _ _ fact530 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1424 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic76 _ _ fact532 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1425 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic93 _ _ fact569 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1426 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic94 _ _ _ fact535 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1427 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic76 _ _ fact537 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1428 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic76 _ _ fact539 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1429 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic71 _ _ fact541 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1430 : ¬(CompactSpace (sp17)) :=
  propLogic76 _ _ fact543 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1431 : LocallyCompactSpace (sp17) :=
  propLogic71 _ _ fact545 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1432 : PrespectralSpace (sp17) :=
  propLogic71 _ _ fact547 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1433 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic71 _ _ fact549 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1434 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic76 _ _ fact551 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1435 : ¬(ZeroDimensionalSpace (sp17)) :=
  have h3455 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3455
  have _h3454 : Nonempty (sp40) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1436 : ¬(Finite (sp17)) :=
  propLogic76 _ _ fact571 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1437 : Countable (sp17) :=
  propLogic71 _ _ fact555 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1438 : FirstCountableTopology (sp17) :=
  propLogic71 _ _ fact557 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1439 : SecondCountableTopology (sp17) :=
  propLogic71 _ _ fact559 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1440 : BaireSpace (sp17) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1441 : T0Space (sp17) :=
  propLogic71 _ _ fact563 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1442 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic76 _ _ fact572 («conditional_rule.closed-extension-t-d» (X := (sp39)))
private theorem fact1443 : ¬(T1Space (sp15)) :=
  have h3473 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3473
  have _h3472 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1444 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have h3477 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3477
  have _h3476 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1445 : ¬(T2Space (sp15)) :=
  have h3481 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3481
  have _h3480 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1446 : TopologyByExample.DSpace (sp15) :=
  propLogic71 _ _ fact576 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1447 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic76 _ _ fact577 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1448 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic76 _ _ fact578 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1449 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic93 _ _ fact579 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1450 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic94 _ _ _ fact580 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1451 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic76 _ _ fact581 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1452 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic76 _ _ fact582 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1453 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic71 _ _ fact583 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1454 : ¬(CompactSpace (sp15)) :=
  propLogic76 _ _ fact584 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1455 : LocallyCompactSpace (sp15) :=
  propLogic71 _ _ fact585 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1456 : PrespectralSpace (sp15) :=
  propLogic71 _ _ fact586 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1457 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic71 _ _ fact587 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1458 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic76 _ _ fact588 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1459 : ¬(ZeroDimensionalSpace (sp15)) :=
  have h3511 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3511
  have _h3510 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1460 : ¬(Finite (sp15)) :=
  propLogic76 _ _ fact590 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1461 : Countable (sp15) :=
  propLogic71 _ _ fact591 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1462 : FirstCountableTopology (sp15) :=
  propLogic71 _ _ fact592 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1463 : SecondCountableTopology (sp15) :=
  propLogic71 _ _ fact593 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1464 : BaireSpace (sp15) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1465 : T0Space (sp15) :=
  propLogic71 _ _ fact595 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1466 : TopologyByExample.TDSpace (sp42) :=
  propLogic71 _ _ fact596 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact1467 : ¬(T1Space (sp42)) :=
  have h3529 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3529
  have _h3528 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact1468 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have h3533 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3533
  have _h3532 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact1469 : ¬(T2Space (sp42)) :=
  have h3537 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3537
  have _h3536 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact1470 : TopologyByExample.DSpace (sp42) :=
  propLogic71 _ _ fact600 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact1471 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic76 _ _ fact601 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact1472 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic76 _ _ fact602 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact1473 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic93 _ _ fact603 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact1474 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic94 _ _ _ fact604 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact1475 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic76 _ _ fact605 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact1476 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic76 _ _ fact606 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact1477 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic71 _ _ fact607 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact1478 : ¬(CompactSpace (sp42)) :=
  propLogic76 _ _ fact608 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact1479 : LocallyCompactSpace (sp42) :=
  propLogic71 _ _ fact609 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact1480 : PrespectralSpace (sp42) :=
  propLogic71 _ _ fact610 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact1481 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic71 _ _ fact611 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact1482 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic76 _ _ fact612 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact1483 : ¬(ZeroDimensionalSpace (sp42)) :=
  have h3567 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3567
  have _h3566 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact1484 : ¬(Finite (sp42)) :=
  propLogic76 _ _ fact614 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact1485 : Countable (sp42) :=
  propLogic71 _ _ fact615 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact1486 : FirstCountableTopology (sp42) :=
  propLogic71 _ _ fact616 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact1487 : SecondCountableTopology (sp42) :=
  propLogic71 _ _ fact617 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact1488 : BaireSpace (sp42) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact1489 : T0Space (sp42) :=
  propLogic71 _ _ fact619 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact1490 : TopologyByExample.DSpace (sp53) :=
  propLogic62 _ _ _ Shared03.fact563 Shared03.fact164 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1491 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic62 _ _ _ Shared03.fact565 Shared03.fact184 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1492 : TopologyByExample.SoberSpace (sp53) :=
  propLogic62 _ _ _ Shared03.fact564 Shared03.fact177 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1493 : TopologyByExample.ScottTopologySpace (sp53) :=
  propLogic62 _ _ _ Shared00.fact142 Shared03.fact175 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1494 : BaireSpace (sp53) :=
  propLogic62 _ _ _ Shared00.fact131 Shared03.fact152 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1495 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic37 _ _ fact650 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1496 : ¬(T1Space (sp2)) :=
  propLogic1 _ _ fact1495 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1497 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic37 _ _ fact655 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1498 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic0 _ _ fact1497 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1499 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1500 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have h3605 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3605
  have _h3604 : Nonempty (sp39) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp39)))
private theorem fact1501 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic30 _ _ fact1500 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1502 : ¬(T2Space (sp2)) :=
  propLogic19 _ _ _ fact1499 fact1501 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1503 : TopologyByExample.DSpace (sp2) :=
  propLogic26 _ _ fact654 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1504 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic37 _ _ fact656 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1505 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic30 _ _ fact657 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1506 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic95 _ _ _ fact658 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1507 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic37 _ _ fact659 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1508 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic37 _ _ fact660 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1509 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic26 _ _ fact661 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1510 : CompactSpace (sp2) :=
  propLogic26 _ _ fact662 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1511 : LocallyCompactSpace (sp2) :=
  propLogic26 _ _ fact663 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1512 : PrespectralSpace (sp2) :=
  propLogic26 _ _ fact664 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1513 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic26 _ _ fact665 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1514 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic37 _ _ fact666 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1515 : LocallyPathConnectedSpace (sp2) :=
  propLogic28 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp16)))
private theorem fact1516 : LocallyConnectedSpace (sp2) :=
  propLogic3 _ _ fact1515 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp2)))
private theorem fact1517 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic15 _ _ _ fact1516 fact1505 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp2)))
private theorem fact1518 : ¬(Finite (sp2)) :=
  propLogic37 _ _ fact668 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1519 : Countable (sp2) :=
  propLogic26 _ _ fact669 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1520 : FirstCountableTopology (sp2) :=
  propLogic26 _ _ fact670 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1521 : SecondCountableTopology (sp2) :=
  propLogic26 _ _ fact671 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1522 : BaireSpace (sp2) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1523 : T0Space (sp2) :=
  propLogic26 _ _ fact673 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1524 : TopologyByExample.TDSpace (sp21) :=
  propLogic26 _ _ fact674 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1525 : TopologyByExample.PathPreconnectedSpace (sp21) :=
  propLogic28 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1526 : PreconnectedSpace (sp21) :=
  propLogic3 _ _ fact1525 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp21)))
private theorem fact1527 : TopologyByExample.HasIsolatedPoint (sp21) :=
  propLogic28 _ («conditional_rule.closed-extension-isolated-point» (X := (sp44)))
private theorem fact1528 : PreconnectedSpace (sp44) :=
  propLogic28 _ («conditional_rule.open-extension-connected» (X := (sp63)))
private theorem fact1529 : ¬(TotallyDisconnectedSpace (sp63)) :=
  propLogic57 _ _ _ Shared01.fact81 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1530 : ¬(TopologyByExample.HasDispersionPoint (sp44)) :=
  propLogic110 _ _ fact1529 («conditional_rule.open-extension-dispersion-point» (X := (sp63)))
private theorem fact1531 : ¬(CompletelyNormalSpace (sp63)) :=
  propLogic57 _ _ _ Shared01.fact66 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1532 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic76 _ _ fact1531 («conditional_rule.open-extension-completely-normal» (X := (sp63)))
private theorem fact1533 : ¬(TopologyByExample.BiconnectedSpace (sp44)) :=
  propLogic112 _ _ _ _ fact675 fact1530 fact1532 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp44)) (h1 := h1) (h3 := h3))
private theorem fact1534 : ¬(TopologyByExample.BiconnectedSpace (sp21)) :=
  propLogic90 _ _ _ fact1528 fact1533 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp44)))
private theorem fact1535 : ¬(Subsingleton (sp21)) :=
  propLogic1 _ _ fact1534 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp21)))
private theorem fact1536 : ¬(T1Space (sp21)) :=
  propLogic40 _ _ _ _ fact1526 fact1527 fact1535 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp21)))
private theorem fact1537 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic37 _ _ fact679 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1538 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic0 _ _ fact1537 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp21)))
private theorem fact1539 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have h3685 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  let : Nonempty TopologyByExample.KhalimskyLine := h3685
  have _h3684 : Nonempty (sp63) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp63)))
private theorem fact1540 : ¬(TopologyByExample.ArcConnectedSpace (sp21)) :=
  propLogic30 _ _ fact1539 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1541 : ¬(T2Space (sp21)) :=
  propLogic19 _ _ _ fact1525 fact1540 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp21)))
private theorem fact1542 : TopologyByExample.DSpace (sp21) :=
  propLogic26 _ _ fact678 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1543 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic37 _ _ fact680 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1544 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic30 _ _ fact681 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1545 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic95 _ _ _ fact682 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1546 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic37 _ _ fact683 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1547 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic37 _ _ fact684 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1548 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic26 _ _ fact685 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1549 : CompactSpace (sp21) :=
  propLogic26 _ _ fact686 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1550 : LocallyCompactSpace (sp21) :=
  propLogic26 _ _ fact687 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1551 : PrespectralSpace (sp21) :=
  propLogic26 _ _ fact688 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1552 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic26 _ _ fact689 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1553 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic37 _ _ fact690 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1554 : LocallyPathConnectedSpace (sp21) :=
  propLogic28 _ («conditional_rule.closed-extension-locally-path-connected» (X := (sp44)))
private theorem fact1555 : LocallyConnectedSpace (sp21) :=
  propLogic3 _ _ fact1554 (fun _ ↦ «conditional_rule.locally-path-connected-implies-locally-connected» (X := (sp21)))
private theorem fact1556 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic15 _ _ _ fact1555 fact1544 (fun _ _ ↦ «conditional_rule.locally-connected-zero-dimensional-implies-alexandrov» (X := (sp21)))
private theorem fact1557 : ¬(Finite (sp21)) :=
  propLogic37 _ _ fact692 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1558 : Countable (sp21) :=
  propLogic26 _ _ fact693 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1559 : FirstCountableTopology (sp21) :=
  propLogic26 _ _ fact694 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1560 : SecondCountableTopology (sp21) :=
  propLogic26 _ _ fact695 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1561 : BaireSpace (sp21) :=
  propLogic28 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1562 : T0Space (sp21) :=
  propLogic26 _ _ fact697 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1563 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic76 _ _ Shared01.fact1025 («conditional_rule.open-extension-t-d» (X := (sp53)))
private theorem fact1564 : ¬(T1Space (sp30)) :=
  have h3735 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3735
  have _h3734 : Nonempty (sp53) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (sp53)))
private theorem fact1565 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have h3739 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3739
  have _h3738 : Nonempty (sp53) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (sp53)))
private theorem fact1566 : ¬(T2Space (sp30)) :=
  have h3743 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3743
  have _h3742 : Nonempty (sp53) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (sp53)))
private theorem fact1567 : TopologyByExample.DSpace (sp30) :=
  propLogic71 _ _ fact1490 («conditional_rule.open-extension-d-space» (X := (sp53)))
private theorem fact1568 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic71 _ _ fact1491 («conditional_rule.open-extension-well-filtered» (X := (sp53)))
private theorem fact1569 : TopologyByExample.SoberSpace (sp30) :=
  propLogic71 _ _ fact1492 («conditional_rule.open-extension-sober» (X := (sp53)))
private theorem fact1570 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic76 _ _ Shared01.fact1011 («conditional_rule.open-extension-alexandrov» (X := (sp53)))
private theorem fact1571 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic71 _ _ fact1493 («conditional_rule.open-extension-scott» (X := (sp53)))
private theorem fact1572 : TopologyByExample.BSpace (sp30) :=
  propLogic71 _ _ Shared01.fact1012 («conditional_rule.open-extension-b-space» (X := (sp53)))
private theorem fact1573 : TopologyByExample.CSpace (sp30) :=
  propLogic71 _ _ Shared01.fact1013 («conditional_rule.open-extension-c-space» (X := (sp53)))
private theorem fact1574 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic71 _ _ Shared01.fact1017 («conditional_rule.open-extension-core-compact» (X := (sp53)))
private theorem fact1575 : CompactSpace (sp30) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (sp53)))
private theorem fact1576 : LocallyCompactSpace (sp30) :=
  propLogic71 _ _ Shared01.fact1022 («conditional_rule.open-extension-locally-compact» (X := (sp53)))
private theorem fact1577 : PrespectralSpace (sp30) :=
  propLogic71 _ _ Shared01.fact1016 («conditional_rule.open-extension-compact-open-basis» (X := (sp53)))
private theorem fact1578 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic71 _ _ Shared01.fact1014 («conditional_rule.open-extension-coherent» (X := (sp53)))
private theorem fact1579 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic76 _ _ Shared01.fact1023 («conditional_rule.open-extension-noetherian» (X := (sp53)))
private theorem fact1580 : ¬(ZeroDimensionalSpace (sp30)) :=
  have h3773 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  let : Nonempty TopologyByExample.NatTopScottSpace := h3773
  have _h3772 : Nonempty (sp53) := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1581 : ¬(Finite (sp30)) :=
  propLogic76 _ _ Shared01.fact1019 («conditional_rule.open-extension-finite» (X := (sp53)))
private theorem fact1582 : Countable (sp30) :=
  propLogic71 _ _ Shared01.fact1018 («conditional_rule.open-extension-countable» (X := (sp53)))
private theorem fact1583 : FirstCountableTopology (sp30) :=
  propLogic71 _ _ Shared01.fact1020 («conditional_rule.open-extension-first-countable» (X := (sp53)))
private theorem fact1584 : SecondCountableTopology (sp30) :=
  propLogic71 _ _ Shared01.fact1024 («conditional_rule.open-extension-second-countable» (X := (sp53)))
private theorem fact1585 : BaireSpace (sp30) :=
  propLogic71 _ _ fact1494 («conditional_rule.open-extension-baire» (X := (sp53)))
private theorem fact1586 : T0Space (sp30) :=
  propLogic71 _ _ Shared01.fact1026 («conditional_rule.open-extension-t0» (X := (sp53)))
private theorem fact1587 : TopologyByExample.TDSpace (sp60) :=
  propLogic71 _ _ Shared03.fact180 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1588 : ¬(T1Space (sp60)) :=
  have _h3790 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1589 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3793 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1590 : ¬(T2Space (sp60)) :=
  have _h3796 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1591 : TopologyByExample.DSpace (sp60) :=
  propLogic71 _ _ Shared03.fact164 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1592 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic71 _ _ Shared03.fact184 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1593 : TopologyByExample.SoberSpace (sp60) :=
  propLogic71 _ _ Shared03.fact177 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1594 : AlexandrovDiscrete (sp60) :=
  propLogic71 _ _ Shared03.fact149 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1595 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic71 _ _ Shared03.fact175 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1596 : TopologyByExample.BSpace (sp60) :=
  propLogic71 _ _ Shared03.fact150 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1597 : TopologyByExample.CSpace (sp60) :=
  propLogic71 _ _ Shared03.fact154 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1598 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic71 _ _ Shared03.fact162 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1599 : CompactSpace (sp60) :=
  propLogic28 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1600 : LocallyCompactSpace (sp60) :=
  propLogic71 _ _ Shared03.fact161 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1601 : PrespectralSpace (sp60) :=
  propLogic71 _ _ Shared03.fact159 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1602 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic71 _ _ Shared03.fact155 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1603 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic76 _ _ Shared03.fact171 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1604 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3825 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  propLogic77 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1605 : ¬(Finite (sp60)) :=
  propLogic76 _ _ Shared03.fact165 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1606 : Countable (sp60) :=
  propLogic71 _ _ Shared03.fact163 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1607 : FirstCountableTopology (sp60) :=
  propLogic71 _ _ Shared03.fact166 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1608 : SecondCountableTopology (sp60) :=
  propLogic71 _ _ Shared03.fact176 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1609 : BaireSpace (sp60) :=
  propLogic71 _ _ Shared03.fact152 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1610 : T0Space (sp60) :=
  propLogic71 _ _ Shared03.fact179 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
-- 00001000000000000000000: product(telophase, johnstone-dcpo)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness2 : (¬(TopologyByExample.TDSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T1Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(T2Space ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Finite ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(Countable ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨Shared03.fact884, fact0, fact1, fact2, Shared03.fact865, Shared03.fact888, Shared03.fact882, Shared03.fact843, Shared03.fact878, Shared03.fact848, Shared03.fact849, Shared03.fact856, fact3, Shared03.fact869, Shared03.fact855, Shared03.fact851, Shared03.fact872, fact4, Shared03.fact867, Shared03.fact861, Shared03.fact868, Shared03.fact879, fact5⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises2 : Core.studyRow ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)) = (fun i ↦ (16 : Nat).testBit i.val) :=
  Core.mk_realises 16 (dec_false Shared03.fact884) (dec_false fact0) (dec_false fact1) (dec_false fact2) (dec_true Shared03.fact865) (dec_false Shared03.fact888) (dec_false Shared03.fact882) (dec_false Shared03.fact843) (dec_false Shared03.fact878) (dec_false Shared03.fact848) (dec_false Shared03.fact849) (dec_false Shared03.fact856) (dec_false fact3) (dec_false Shared03.fact869) (dec_false Shared03.fact855) (dec_false Shared03.fact851) (dec_false Shared03.fact872) (dec_false fact4) (dec_false Shared03.fact867) (dec_false Shared03.fact861) (dec_false Shared03.fact868) (dec_false Shared03.fact879) (dec_false fact5)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow2 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (16 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)), inferInstance, Shared03.fact887, realises2⟩
-- 10001100000000000000000: sum(line-two-origins, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact6, fact7, fact8, fact9, fact10, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23, fact24, fact25, fact26, fact27, fact28, fact29⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (49 : Nat).testBit i.val) :=
  Core.mk_realises 49 (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_true fact10) (dec_true fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23) (dec_false fact24) (dec_false fact25) (dec_false fact26) (dec_false fact27) (dec_false fact28) (dec_false fact29)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (49 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact30, realises6⟩
-- 00001000000010000000000: open-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness16 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) := ⟨Shared02.fact399, fact31, fact32, fact33, Shared02.fact378, Shared02.fact404, Shared02.fact397, Shared02.fact356, Shared02.fact393, Shared02.fact358, Shared02.fact360, Shared02.fact368, Shared02.fact364, Shared02.fact384, Shared02.fact366, Shared02.fact363, Shared02.fact386, fact34, Shared02.fact380, Shared02.fact374, Shared02.fact382, Shared02.fact395, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises16 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4112 : Nat).testBit i.val) :=
  Core.mk_realises 4112 (dec_false Shared02.fact399) (dec_false fact31) (dec_false fact32) (dec_false fact33) (dec_true Shared02.fact378) (dec_false Shared02.fact404) (dec_false Shared02.fact397) (dec_false Shared02.fact356) (dec_false Shared02.fact393) (dec_false Shared02.fact358) (dec_false Shared02.fact360) (dec_false Shared02.fact368) (dec_true Shared02.fact364) (dec_false Shared02.fact384) (dec_false Shared02.fact366) (dec_false Shared02.fact363) (dec_false Shared02.fact386) (dec_false fact34) (dec_false Shared02.fact380) (dec_false Shared02.fact374) (dec_false Shared02.fact382) (dec_false Shared02.fact395) (dec_false fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow16 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4112 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, Shared02.fact402, realises16⟩
-- 10000000000101000000000: sum(long-circle, product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact37, fact39, fact41, fact43, fact45, fact47, fact49, fact50, fact51, fact52, fact53, fact55, fact57, fact59, fact60, fact62, fact63, fact64, fact65, fact66, fact67, fact68, fact70⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true fact37) (dec_false fact39) (dec_false fact41) (dec_false fact43) (dec_false fact45) (dec_false fact47) (dec_false fact49) (dec_false fact50) (dec_false fact51) (dec_false fact52) (dec_false fact53) (dec_true fact55) (dec_false fact57) (dec_true fact59) (dec_false fact60) (dec_false fact62) (dec_false fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact70)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact72, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact73, fact74, fact76, fact78, fact80, fact82, fact84, fact86, fact88, fact90, fact92, fact94, fact96, fact98, fact100, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false fact73) (dec_false fact74) (dec_false fact76) (dec_false fact78) (dec_true fact80) (dec_false fact82) (dec_false fact84) (dec_false fact86) (dec_false fact88) (dec_false fact90) (dec_false fact92) (dec_true fact94) (dec_false fact96) (dec_true fact98) (dec_false fact100) (dec_false fact102) (dec_false fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact118, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact119, fact120, fact75, fact77, fact79, fact81, fact83, fact85, fact87, fact89, fact91, fact93, fact95, fact97, fact99, fact101, fact103, fact105, fact107, fact109, fact111, fact113, fact115⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact119) (dec_true fact120) (dec_false fact75) (dec_false fact77) (dec_true fact79) (dec_false fact81) (dec_false fact83) (dec_false fact85) (dec_false fact87) (dec_false fact89) (dec_false fact91) (dec_true fact93) (dec_false fact95) (dec_true fact97) (dec_false fact99) (dec_false fact101) (dec_false fact103) (dec_false fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact117, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact124, fact125, fact127, fact128, fact130, fact132, fact134, fact135, fact136, fact137, fact138, fact139, fact140, fact141, fact142, fact144, fact145, fact150, fact151, fact153, fact154, fact155, fact159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact124) (dec_true fact125) (dec_true fact127) (dec_true fact128) (dec_true fact130) (dec_true fact132) (dec_true fact134) (dec_false fact135) (dec_false fact136) (dec_false fact137) (dec_false fact138) (dec_false fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_true fact144) (dec_false fact145) (dec_false fact150) (dec_false fact151) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact161, realises179⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact36, fact38, fact40, fact42, fact44, fact46, fact48, fact162, fact163, fact164, fact165, fact54, fact56, fact58, fact166, fact61, fact167, fact168, fact169, fact170, fact172, fact174, fact69⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact46) (dec_false fact48) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_true fact54) (dec_false fact56) (dec_true fact58) (dec_false fact166) (dec_false fact61) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_false fact170) (dec_true fact172) (dec_true fact174) (dec_false fact69)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact71, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_true fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_true fact195) (dec_true fact196) (dec_false fact197)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact198, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact199, fact200, fact201, fact202, fact204, fact206, fact208, fact209, fact211, fact213, fact215, fact217, fact219, fact221, fact223, fact225, fact227, fact228, fact229, fact231, fact233, fact235, fact237⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_false fact204) (dec_false fact206) (dec_false fact208) (dec_false fact209) (dec_false fact211) (dec_false fact213) (dec_false fact215) (dec_true fact217) (dec_false fact219) (dec_true fact221) (dec_true fact223) (dec_false fact225) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact231) (dec_true fact233) (dec_true fact235) (dec_false fact237)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact239, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact240, fact241, fact242, fact243, fact203, fact205, fact207, fact244, fact210, fact212, fact214, fact216, fact218, fact220, fact222, fact224, fact226, fact245, fact246, fact230, fact232, fact234, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact203) (dec_false fact205) (dec_false fact207) (dec_false fact244) (dec_false fact210) (dec_false fact212) (dec_false fact214) (dec_true fact216) (dec_false fact218) (dec_true fact220) (dec_true fact222) (dec_false fact224) (dec_false fact226) (dec_false fact245) (dec_false fact246) (dec_false fact230) (dec_true fact232) (dec_true fact234) (dec_false fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact238, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact247, fact248, fact249, fact250, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact260, fact262, fact264, fact266, fact268, fact270, fact271, fact272, fact274, fact276, fact278, fact279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact260) (dec_false fact262) (dec_true fact264) (dec_true fact266) (dec_false fact268) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact274) (dec_true fact276) (dec_true fact278) (dec_false fact279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact281, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_true fact293) (dec_false fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_true fact302) (dec_true fact303) (dec_false fact304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact305, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact319, fact321, fact327, fact328, fact331, fact335, fact336, fact338, fact341, fact343, fact346, fact350, fact353, fact356, fact357, fact358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact309) (dec_false fact310) (dec_false fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact319) (dec_false fact321) (dec_false fact327) (dec_false fact328) (dec_false fact331) (dec_false fact335) (dec_false fact336) (dec_false fact338) (dec_true fact341) (dec_false fact343) (dec_false fact346) (dec_false fact350) (dec_false fact353) (dec_true fact356) (dec_true fact357) (dec_false fact358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact360, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact361, fact362, fact363, fact364, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_true fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_false fact381) (dec_true fact382) (dec_true fact383) (dec_false fact384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact385, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_true fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_false fact399) (dec_false fact400) (dec_true fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_false fact405) (dec_true fact406) (dec_true fact407) (dec_false fact408)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact409, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true fact410) (dec_true fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_true fact431) (dec_false fact432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, fact433, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact434) (dec_false fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact446) (dec_false fact447) (dec_false fact448) (dec_true fact449) (dec_false fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_true fact454) (dec_true fact455) (dec_false fact456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact457, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_true fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_true fact470) (dec_false fact471) (dec_false fact472) (dec_true fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_false fact477) (dec_true fact478) (dec_true fact479) (dec_false fact480)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact481, realises382⟩
-- 10001000000010010000110: open-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness383 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises383 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  Core.mk_realises 3182609 (dec_true fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_true fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_true fact494) (dec_false fact495) (dec_false fact496) (dec_true fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact501) (dec_true fact502) (dec_true fact503) (dec_false fact504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow383 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182609 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact505, realises383⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact123, fact122, fact126, fact121, fact129, fact131, fact133, fact509, fact510, fact514, fact513, fact515, fact518, fact512, fact519, fact143, fact520, fact149, fact522, fact152, fact516, fact523, fact158⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact123) (dec_true fact122) (dec_true fact126) (dec_true fact121) (dec_true fact129) (dec_true fact131) (dec_true fact133) (dec_false fact509) (dec_false fact510) (dec_false fact514) (dec_false fact513) (dec_false fact515) (dec_false fact518) (dec_false fact512) (dec_false fact519) (dec_true fact143) (dec_false fact520) (dec_false fact149) (dec_false fact522) (dec_true fact152) (dec_true fact516) (dec_true fact523) (dec_false fact158)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact160, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact524, fact525, fact526, fact527, fact529, fact531, fact533, fact534, fact536, fact538, fact540, fact542, fact544, fact546, fact548, fact550, fact552, fact553, fact554, fact556, fact558, fact560, fact562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact529) (dec_false fact531) (dec_false fact533) (dec_false fact534) (dec_false fact536) (dec_false fact538) (dec_false fact540) (dec_true fact542) (dec_false fact544) (dec_true fact546) (dec_true fact548) (dec_true fact550) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_true fact556) (dec_true fact558) (dec_true fact560) (dec_false fact562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact564, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact565, fact566, fact567, fact568, fact528, fact530, fact532, fact569, fact535, fact537, fact539, fact541, fact543, fact545, fact547, fact549, fact551, fact570, fact571, fact555, fact557, fact559, fact561⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact528) (dec_false fact530) (dec_false fact532) (dec_false fact569) (dec_false fact535) (dec_false fact537) (dec_false fact539) (dec_true fact541) (dec_false fact543) (dec_true fact545) (dec_true fact547) (dec_true fact549) (dec_false fact551) (dec_false fact570) (dec_false fact571) (dec_true fact555) (dec_true fact557) (dec_true fact559) (dec_false fact561)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact563, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_true fact576) (dec_false fact577) (dec_false fact578) (dec_false fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_true fact583) (dec_false fact584) (dec_true fact585) (dec_true fact586) (dec_true fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_true fact591) (dec_true fact592) (dec_true fact593) (dec_false fact594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact595, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_true fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_true fact607) (dec_false fact608) (dec_true fact609) (dec_true fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_true fact615) (dec_true fact616) (dec_true fact617) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact619, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact630, fact632, fact633, fact634, fact635, fact636, fact638, fact639, fact640, fact641, fact643, fact644, fact645, fact646⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_true fact628) (dec_true fact630) (dec_true fact632) (dec_true fact633) (dec_false fact634) (dec_true fact635) (dec_true fact636) (dec_true fact638) (dec_false fact639) (dec_false fact640) (dec_false fact641) (dec_true fact643) (dec_true fact644) (dec_true fact645) (dec_false fact646)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact647, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact648, Shared01.fact983, Shared01.fact963, Shared01.fact988, Shared01.fact953, Shared01.fact989, Shared01.fact975, fact649, Shared01.fact971, fact629, fact631, Shared01.fact952, Shared01.fact945, Shared01.fact964, Shared01.fact949, fact637, Shared01.fact966, Shared01.fact990, Shared01.fact955, fact642, Shared01.fact957, Shared01.fact974, Shared01.fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact648) (dec_false Shared01.fact983) (dec_false Shared01.fact963) (dec_false Shared01.fact988) (dec_false Shared01.fact953) (dec_false Shared01.fact989) (dec_false Shared01.fact975) (dec_true fact649) (dec_true Shared01.fact971) (dec_true fact629) (dec_true fact631) (dec_true Shared01.fact952) (dec_false Shared01.fact945) (dec_true Shared01.fact964) (dec_true Shared01.fact949) (dec_true fact637) (dec_false Shared01.fact966) (dec_false Shared01.fact990) (dec_false Shared01.fact955) (dec_true fact642) (dec_true Shared01.fact957) (dec_true Shared01.fact974) (dec_false Shared01.fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact978, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671, fact672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_true fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_false fact660) (dec_true fact661) (dec_true fact662) (dec_true fact663) (dec_true fact664) (dec_true fact665) (dec_false fact666) (dec_false fact667) (dec_false fact668) (dec_true fact669) (dec_true fact670) (dec_true fact671) (dec_false fact672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact673, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact674) (dec_false fact675) (dec_false fact676) (dec_false fact677) (dec_true fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_true fact685) (dec_true fact686) (dec_true fact687) (dec_true fact688) (dec_true fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_true fact694) (dec_true fact695) (dec_false fact696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact697, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_true fact706) (dec_true fact707) (dec_true fact708) (dec_true fact709) (dec_true fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717) (dec_true fact718) (dec_true fact719) (dec_false fact720)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact721, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_false fact727) (dec_false fact728) (dec_true fact729) (dec_true fact730) (dec_true fact731) (dec_true fact732) (dec_true fact733) (dec_true fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_true fact741) (dec_true fact742) (dec_true fact743) (dec_false fact744)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact745, realises487⟩
-- 00001000000000000000001: closed-extension(product(telophase, johnstone-dcpo))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness501 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace)))) := ⟨fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises501 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))) = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  Core.mk_realises 4194320 (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_false fact749) (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_true fact768)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow501 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4194320 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.Telophase) × (TopologyByExample.JohnstoneDcpoSpace))), inferInstance, fact769, realises501⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact770) (dec_false fact771) (dec_false fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_false fact782) (dec_true fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_true fact792)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact793, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_false fact806) (dec_true fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_true fact816)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact817, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact818, fact819, fact820, fact821, fact822, fact824, fact823, fact825, fact826, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_true fact822) (dec_true fact824) (dec_true fact823) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_true fact829) (dec_false fact830) (dec_true fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_true fact840)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact841, realises531⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact842, fact843, fact844, fact845, fact846, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_true fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_true fact854) (dec_true fact855) (dec_true fact856) (dec_false fact857) (dec_true fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_true fact866)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact867, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared03.fact206, Shared03.fact205, Shared03.fact190, fact868, Shared03.fact215, fact847, Shared03.fact228, Shared03.fact186, Shared03.fact225, Shared03.fact198, Shared03.fact207, Shared03.fact210, Shared03.fact199, Shared03.fact209, Shared03.fact197, fact858, Shared03.fact224, Shared03.fact196, Shared03.fact219, Shared03.fact214, Shared03.fact223, Shared03.fact227, Shared03.fact203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared03.fact206) (dec_true Shared03.fact205) (dec_true Shared03.fact190) (dec_true fact868) (dec_true Shared03.fact215) (dec_true fact847) (dec_true Shared03.fact228) (dec_false Shared03.fact186) (dec_false Shared03.fact225) (dec_false Shared03.fact198) (dec_false Shared03.fact207) (dec_true Shared03.fact210) (dec_true Shared03.fact199) (dec_true Shared03.fact209) (dec_false Shared03.fact197) (dec_true fact858) (dec_false Shared03.fact224) (dec_false Shared03.fact196) (dec_false Shared03.fact219) (dec_false Shared03.fact214) (dec_false Shared03.fact223) (dec_false Shared03.fact227) (dec_true Shared03.fact203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared03.fact230, realises629⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact892⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_true fact890) (dec_true fact892)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact893, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact894, fact895, fact896, fact897, fact898, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_true fact898) (dec_true fact900) (dec_true fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_false fact914) (dec_true fact915) (dec_true fact916) (dec_true fact917)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact918, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact931) (dec_false fact932) (dec_false fact933) (dec_false fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact939) (dec_true fact940) (dec_true fact941)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact942, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_true fact947) (dec_true fact948) (dec_true fact949) (dec_false fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_true fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_true fact963) (dec_true fact964) (dec_true fact965)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact966, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_true fact987) (dec_true fact988) (dec_true fact989)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact990, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_true fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011) (dec_true fact1012) (dec_true fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1014, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1015, fact1016, fact1017, fact1018, fact1019, fact1021, fact1020, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_true fact1021) (dec_true fact1020) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_true fact1026) (dec_false fact1027) (dec_true fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_true fact1035) (dec_true fact1036) (dec_true fact1037)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1038, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_true fact1043) (dec_true fact1044) (dec_true fact1045) (dec_false fact1046) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1051) (dec_true fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_true fact1059) (dec_true fact1060) (dec_true fact1061)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1062, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared01.fact119, Shared01.fact118, Shared01.fact134, Shared01.fact138, Shared01.fact131, fact11, Shared01.fact136, Shared01.fact115, Shared01.fact135, Shared01.fact114, Shared01.fact120, Shared01.fact128, Shared01.fact124, Shared01.fact127, Shared01.fact113, Shared01.fact121, Shared01.fact132, Shared01.fact139, Shared01.fact133, Shared01.fact130, fact171, fact173, Shared01.fact117⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared01.fact119) (dec_true Shared01.fact118) (dec_false Shared01.fact134) (dec_false Shared01.fact138) (dec_true Shared01.fact131) (dec_true fact11) (dec_true Shared01.fact136) (dec_false Shared01.fact115) (dec_false Shared01.fact135) (dec_false Shared01.fact114) (dec_false Shared01.fact120) (dec_true Shared01.fact128) (dec_false Shared01.fact124) (dec_true Shared01.fact127) (dec_false Shared01.fact113) (dec_false Shared01.fact121) (dec_false Shared01.fact132) (dec_false Shared01.fact139) (dec_false Shared01.fact133) (dec_false Shared01.fact130) (dec_true fact171) (dec_true fact173) (dec_true Shared01.fact117)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared01.fact137, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_true fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_true fact1074) (dec_false fact1075) (dec_true fact1076) (dec_true fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_true fact1083) (dec_true fact1084) (dec_true fact1085)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1086, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_true fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_true fact1100) (dec_true fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_true fact1107) (dec_true fact1108) (dec_true fact1109)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1110, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1111, fact1112, fact1113, fact1114, fact1115, fact1118, fact1119, fact1120, fact1122, fact1124, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1139⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_true fact1115) (dec_true fact1118) (dec_true fact1119) (dec_false fact1120) (dec_false fact1122) (dec_false fact1124) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_true fact1129) (dec_true fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_true fact1137) (dec_true fact1139)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1140, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1141, fact1142, fact1143, fact1144, fact251, fact1117, fact1116, fact1145, fact1121, fact1123, fact1125, fact259, fact261, fact263, fact265, fact267, fact269, fact1146, fact1147, fact273, fact275, fact277, fact1138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_true fact251) (dec_true fact1117) (dec_true fact1116) (dec_false fact1145) (dec_false fact1121) (dec_false fact1123) (dec_false fact1125) (dec_true fact259) (dec_false fact261) (dec_true fact263) (dec_true fact265) (dec_false fact267) (dec_false fact269) (dec_false fact1146) (dec_false fact1147) (dec_false fact273) (dec_true fact275) (dec_true fact277) (dec_true fact1138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact280, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_true fact1169) (dec_true fact1170)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1171, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_true fact1193) (dec_true fact1194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1195, realises953⟩
-- 10001000000000010000111: closed-extension(sum(k-topology, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness954 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises954 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  Core.mk_realises 7372817 (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_true fact1218)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow954 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372817 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1219, realises954⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_true fact1224) (dec_true fact1225) (dec_true fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_false fact1233) (dec_false fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_true fact1240) (dec_true fact1241) (dec_true fact1242)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1243, realises955⟩
-- 11111110000000010000111: k-topology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness957 : (TopologyByExample.TDSpace TopologyByExample.KTopology) ∧ (T1Space TopologyByExample.KTopology) ∧ (TopologyByExample.KCSpace TopologyByExample.KTopology) ∧ (T2Space TopologyByExample.KTopology) ∧ (TopologyByExample.DSpace TopologyByExample.KTopology) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KTopology) ∧ (TopologyByExample.SoberSpace TopologyByExample.KTopology) ∧ (¬(AlexandrovDiscrete TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KTopology)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KTopology)) ∧ (¬(CompactSpace TopologyByExample.KTopology)) ∧ (¬(LocallyCompactSpace TopologyByExample.KTopology)) ∧ (¬(PrespectralSpace TopologyByExample.KTopology)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KTopology) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KTopology)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KTopology)) ∧ (¬(Finite TopologyByExample.KTopology)) ∧ (¬(Countable TopologyByExample.KTopology)) ∧ (FirstCountableTopology TopologyByExample.KTopology) ∧ (SecondCountableTopology TopologyByExample.KTopology) ∧ (BaireSpace TopologyByExample.KTopology) := ⟨fact308, fact307, fact339, fact306, fact365, fact899, fact329, fact318, fact320, fact326, fact325, fact330, fact334, fact324, fact337, fact340, fact342, fact345, fact349, fact352, fact355, fact354, fact891⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises957 : Core.studyRow (TopologyByExample.KTopology) = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  Core.mk_realises 7372927 (dec_true fact308) (dec_true fact307) (dec_true fact339) (dec_true fact306) (dec_true fact365) (dec_true fact899) (dec_true fact329) (dec_false fact318) (dec_false fact320) (dec_false fact326) (dec_false fact325) (dec_false fact330) (dec_false fact334) (dec_false fact324) (dec_false fact337) (dec_true fact340) (dec_false fact342) (dec_false fact345) (dec_false fact349) (dec_false fact352) (dec_true fact355) (dec_true fact354) (dec_true fact891)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow957 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372927 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KTopology), inferInstance, fact359, realises957⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_true fact1256) (dec_false fact1257) (dec_false fact1258) (dec_true fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_true fact1265) (dec_true fact1266)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1267, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1268, fact1269, fact1271, fact1275, fact1276, fact1270, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1268) (dec_false fact1269) (dec_false fact1271) (dec_false fact1275) (dec_true fact1276) (dec_false fact1270) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_false fact1280) (dec_false fact1281) (dec_false fact1282) (dec_true fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_false fact1287) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_true fact1293) (dec_true fact1294) (dec_true fact1295)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1296, realises961⟩
-- 10001000000010010000111: closed-extension(open-extension(sum(k-topology, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness962 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1297, fact1309, fact1311, fact1314, fact1315, fact1310, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises962 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  Core.mk_realises 7376913 (dec_true fact1297) (dec_false fact1309) (dec_false fact1311) (dec_false fact1314) (dec_true fact1315) (dec_false fact1310) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_false fact1323) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_true fact1332) (dec_true fact1333) (dec_true fact1334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow962 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376913 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1335, realises962⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_true fact1340) (dec_true fact1341) (dec_true fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_false fact1346) (dec_false fact1347) (dec_true fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_true fact1356) (dec_true fact1357) (dec_true fact1358)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1359, realises963⟩
-- 10001110000010010000111: open-extension(k-topology)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness964 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.KTopology)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KTopology))) := ⟨fact1360, fact1365, fact1373, fact1371, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1388, fact1389, fact1390, fact1366, fact1391, fact1392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises964 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KTopology)) = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  Core.mk_realises 7377009 (dec_true fact1360) (dec_false fact1365) (dec_false fact1373) (dec_false fact1371) (dec_true fact1374) (dec_true fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_false fact1386) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact1366) (dec_true fact1391) (dec_true fact1392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow964 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377009 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KTopology)), inferInstance, fact1393, realises964⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_true fact1405) (dec_false fact1406) (dec_true fact1407) (dec_true fact1408) (dec_true fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1417, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_true fact1431) (dec_true fact1432) (dec_true fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1441, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_true fact1453) (dec_false fact1454) (dec_true fact1455) (dec_true fact1456) (dec_true fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1462) (dec_true fact1463) (dec_true fact1464)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1465, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1466) (dec_false fact1467) (dec_false fact1468) (dec_false fact1469) (dec_true fact1470) (dec_false fact1471) (dec_false fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_false fact1478) (dec_true fact1479) (dec_true fact1480) (dec_true fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_true fact1486) (dec_true fact1487) (dec_true fact1488)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1489, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared01.fact1025, Shared01.fact1027, Shared01.fact1021, Shared01.fact1028, fact1490, fact1491, fact1492, Shared01.fact1011, fact1493, Shared01.fact1012, Shared01.fact1013, Shared01.fact1017, Shared01.fact1015, Shared01.fact1022, Shared01.fact1016, Shared01.fact1014, Shared01.fact1023, Shared01.fact1029, Shared01.fact1019, Shared01.fact1018, Shared01.fact1020, Shared01.fact1024, fact1494⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared01.fact1025) (dec_false Shared01.fact1027) (dec_false Shared01.fact1021) (dec_false Shared01.fact1028) (dec_true fact1490) (dec_true fact1491) (dec_true fact1492) (dec_false Shared01.fact1011) (dec_true fact1493) (dec_true Shared01.fact1012) (dec_true Shared01.fact1013) (dec_true Shared01.fact1017) (dec_false Shared01.fact1015) (dec_true Shared01.fact1022) (dec_true Shared01.fact1016) (dec_true Shared01.fact1014) (dec_false Shared01.fact1023) (dec_false Shared01.fact1029) (dec_false Shared01.fact1019) (dec_true Shared01.fact1018) (dec_true Shared01.fact1020) (dec_true Shared01.fact1024) (dec_true fact1494)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared01.fact1026, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact180, Shared03.fact182, Shared03.fact170, Shared03.fact183, Shared03.fact164, Shared03.fact184, Shared03.fact177, Shared03.fact149, Shared03.fact175, Shared03.fact150, Shared03.fact154, Shared03.fact162, Shared03.fact158, Shared03.fact161, Shared03.fact159, Shared03.fact155, Shared03.fact171, Shared03.fact169, Shared03.fact165, Shared03.fact163, Shared03.fact166, Shared03.fact176, Shared03.fact152⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact180) (dec_false Shared03.fact182) (dec_false Shared03.fact170) (dec_false Shared03.fact183) (dec_true Shared03.fact164) (dec_true Shared03.fact184) (dec_true Shared03.fact177) (dec_true Shared03.fact149) (dec_true Shared03.fact175) (dec_true Shared03.fact150) (dec_true Shared03.fact154) (dec_true Shared03.fact162) (dec_false Shared03.fact158) (dec_true Shared03.fact161) (dec_true Shared03.fact159) (dec_true Shared03.fact155) (dec_false Shared03.fact171) (dec_false Shared03.fact169) (dec_false Shared03.fact165) (dec_true Shared03.fact163) (dec_true Shared03.fact166) (dec_true Shared03.fact176) (dec_true Shared03.fact152)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact179, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1495, fact1496, fact1498, fact1502, fact1503, fact1497, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1495) (dec_false fact1496) (dec_false fact1498) (dec_false fact1502) (dec_true fact1503) (dec_false fact1497) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_true fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1517) (dec_false fact1518) (dec_true fact1519) (dec_true fact1520) (dec_true fact1521) (dec_true fact1522)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1523, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1524, fact1536, fact1538, fact1541, fact1542, fact1537, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1524) (dec_false fact1536) (dec_false fact1538) (dec_false fact1541) (dec_true fact1542) (dec_false fact1537) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1548) (dec_true fact1549) (dec_true fact1550) (dec_true fact1551) (dec_true fact1552) (dec_false fact1553) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1562, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_false fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569) (dec_false fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575) (dec_true fact1576) (dec_true fact1577) (dec_true fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1586, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1587) (dec_false fact1588) (dec_false fact1589) (dec_false fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593) (dec_true fact1594) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_true fact1600) (dec_true fact1601) (dec_true fact1602) (dec_false fact1603) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1610, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
