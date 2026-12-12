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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp5 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp8 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp10 := (TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp12 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp16 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp18 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp21 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp22 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp23 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp24 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp25 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp28 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp29 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp31 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp32 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp34 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp35 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp42 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp43 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp44 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp45 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp46 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp49 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp50 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp51 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp52 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp53 := (TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp54 := TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp55 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp56 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp57 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp58 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp59 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp60 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp61 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp62 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp63 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp64 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp65 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp66 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp67 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp70 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp10) :=
  propLogic48 _ _ _ Shared03.fact271 Shared03.fact507 («conditional_rule.sum-t-d» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp10)) :=
  propLogic21 _ _ _ Shared03.fact486 («conditional_rule.sum-t1» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic13 _ _ _ Shared03.fact286 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp10)) :=
  propLogic13 _ _ _ Shared03.fact290 («conditional_rule.sum-t2» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp10) :=
  propLogic48 _ _ _ Shared03.fact283 Shared03.fact477 («conditional_rule.sum-d-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic48 _ _ _ Shared03.fact291 Shared03.fact510 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic21 _ _ _ Shared03.fact506 («conditional_rule.sum-sober» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic13 _ _ _ Shared03.fact267 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic13 _ _ _ Shared03.fact287 («conditional_rule.sum-scott» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic13 _ _ _ Shared03.fact266 («conditional_rule.sum-b-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic13 _ _ _ Shared03.fact272 («conditional_rule.sum-c-space» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic21 _ _ _ Shared03.fact474 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(CompactSpace (sp10)) :=
  propLogic13 _ _ _ Shared03.fact276 («conditional_rule.sum-compact» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic21 _ _ _ Shared03.fact489 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(PrespectralSpace (sp10)) :=
  propLogic13 _ _ _ Shared03.fact265 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic13 _ _ _ Shared03.fact273 («conditional_rule.sum-coherent» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic13 _ _ _ Shared03.fact284 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic13 _ _ _ Shared03.fact292 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(Finite (sp10)) :=
  propLogic13 _ _ _ Shared03.fact285 («conditional_rule.sum-finite» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Countable (sp10)) :=
  propLogic13 _ _ _ Shared03.fact282 («conditional_rule.sum-countable» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(FirstCountableTopology (sp10)) :=
  propLogic21 _ _ _ Shared03.fact483 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(SecondCountableTopology (sp10)) :=
  propLogic21 _ _ _ Shared03.fact505 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(BaireSpace (sp10)) :=
  propLogic21 _ _ _ Shared03.fact458 («conditional_rule.sum-baire» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : T0Space (sp10) :=
  propLogic48 _ _ _ Shared03.fact289 Shared03.fact508 («conditional_rule.sum-t0» (X := (sp70)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty (sp70) := by
  have h52 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h52
  have h53 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h52
    exact (inferInstance))
  let : Nonempty Bool := h53
  have h51 : Nonempty (sp70) := (by
    let I := Bool
    let h_nontrivial := h52
    let h_nonempty := h53
    exact (inferInstance))
  exact h51
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition25 : Nonempty TopologyByExample.NatUpperSpace := by
  have h55 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h55
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h54 : Nonempty (sp70) := condition24
  have _h56 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic55 _ _ _ Shared03.fact286 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic14 _ _ _ fact26 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (sp51)))
private theorem fact28 : ¬(T2Space (sp51)) :=
  have _h61 : Nonempty (sp70) := condition24
  have _h62 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared03.fact290 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact29 : ¬(T2Space (sp21)) :=
  propLogic14 _ _ _ fact28 («conditional_rule.sum-t2» (X := (sp69)) (Y := (sp51)))
private theorem fact30 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h67 : Nonempty (sp70) := condition24
  have _h68 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic54 _ _ _ _ _ Shared03.fact709 («conditional_rule.product-well-filtered-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic14 _ _ _ fact30 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (sp51)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h73 : Nonempty (sp70) := condition24
  have _h74 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic21 _ _ _ Shared03.fact710 («conditional_rule.product-sober» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact33 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic14 _ _ _ fact32 («conditional_rule.sum-sober» (X := (sp69)) (Y := (sp51)))
private theorem fact34 : ¬(LocallyPathConnectedSpace (sp69)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact35 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp69)))
private theorem fact36 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic19 _ _ _ fact35 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (sp51)))
private theorem fact37 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic7 _ _ _ Shared01.fact1090 fact35 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp69)))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic19 _ _ _ fact37 («conditional_rule.sum-scott» (X := (sp69)) (Y := (sp51)))
private theorem fact39 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact40 : TopologyByExample.KCSpace (sp69) :=
  propLogic109 _ _ _ _ _ _ _ _ _ _ Shared01.fact1077 fact39 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact42 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact44 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact45 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic26 _ _ _ fact42 fact44 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic22 _ _ fact45 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact47 : ¬(PrespectralSpace (sp69)) :=
  propLogic0 _ _ _ fact40 fact46 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp69)))
private theorem fact48 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp69)))
private theorem fact49 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic19 _ _ _ fact48 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (sp51)))
private theorem fact50 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic7 _ _ _ Shared01.fact1090 fact35 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp69)))
private theorem fact51 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic19 _ _ _ fact50 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (sp51)))
private theorem fact52 : ¬(CompactSpace (sp51)) :=
  have _h107 : Nonempty (sp70) := condition24
  have _h108 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared03.fact276 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact53 : ¬(CompactSpace (sp21)) :=
  propLogic14 _ _ _ fact52 («conditional_rule.sum-compact» (X := (sp69)) (Y := (sp51)))
private theorem fact54 : TopologyByExample.SoberSpace (sp69) :=
  propLogic90 _ _ _ _ _ _ _ _ _ _ Shared01.fact1077 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : LocallyCompactSpace (sp69) :=
  propLogic29 _ _ _ fact54 Shared01.fact1083 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp69)))
private theorem fact56 : LocallyCompactSpace (sp51) :=
  propLogic9 _ _ _ Shared03.fact279 Shared03.fact122 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact57 : LocallyCompactSpace (sp21) :=
  propLogic20 _ _ _ fact55 fact56 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (sp51)))
private theorem fact58 : ¬(PrespectralSpace (sp21)) :=
  propLogic19 _ _ _ fact47 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (sp51)))
private theorem fact59 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h123 : Nonempty (sp70) := condition24
  have _h124 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic57 _ _ _ _ _ Shared03.fact273 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact60 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic14 _ _ _ fact59 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (sp51)))
private theorem fact61 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact62 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact63 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic22 _ _ fact63 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact65 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic19 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (sp51)))
private theorem fact66 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic19 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (sp51)))
private theorem fact67 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(Finite (sp69)) :=
  propLogic72 _ _ fact67 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact69 : ¬(Finite (sp21)) :=
  propLogic19 _ _ _ fact68 («conditional_rule.sum-finite» (X := (sp69)) (Y := (sp51)))
private theorem fact70 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact71 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact72 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact73 : ¬(Countable (sp69)) :=
  propLogic72 _ _ fact72 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact74 : ¬(Countable (sp21)) :=
  propLogic19 _ _ _ fact73 («conditional_rule.sum-countable» (X := (sp69)) (Y := (sp51)))
private theorem fact75 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact76 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact77 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic65 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact78 : ¬(FirstCountableTopology (sp69)) :=
  propLogic123 _ _ _ Shared01.fact1088 fact77 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact79 : ¬(FirstCountableTopology (sp21)) :=
  propLogic19 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (sp51)))
private theorem fact80 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(SecondCountableTopology (sp69)) :=
  propLogic22 _ _ fact80 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(SecondCountableTopology (sp21)) :=
  propLogic19 _ _ _ fact81 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (sp51)))
private theorem fact83 : ¬(BaireSpace (sp51)) :=
  have _h165 : Nonempty (sp70) := condition24
  have _h166 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic64 _ _ _ _ _ _ _ Shared03.fact684 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact84 : ¬(BaireSpace (sp21)) :=
  propLogic14 _ _ _ fact83 («conditional_rule.sum-baire» (X := (sp69)) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h172 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h172
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h171 : Nonempty (sp70) := condition24
  have _h173 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic59 _ _ _ Shared03.fact629 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : ¬(TopologyByExample.KCSpace (sp18)) :=
  propLogic46 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact88 : ¬(T2Space (sp43)) :=
  have _h178 : Nonempty (sp70) := condition24
  have _h179 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic14 _ _ _ Shared03.fact640 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(T2Space (sp18)) :=
  propLogic46 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact90 : LocallyCompactSpace (sp43) :=
  propLogic10 _ _ _ Shared03.fact279 Shared03.fact119 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : LocallyCompactSpace (sp18) :=
  propLogic49 _ _ _ Shared03.fact807 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h188 : Nonempty (sp70) := condition24
  have _h189 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic14 _ _ _ Shared03.fact644 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp18)) :=
  propLogic46 _ _ _ fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact94 : ¬(BaireSpace (sp43)) :=
  have _h194 : Nonempty (sp70) := condition24
  have _h195 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic60 _ _ _ _ _ _ _ Shared03.fact413 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : ¬(BaireSpace (sp18)) :=
  propLogic46 _ _ _ fact94 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact96 : TopologyByExample.TDSpace (sp43) :=
  propLogic10 _ _ _ Shared03.fact271 Shared03.fact432 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : T1Space (sp43) :=
  propLogic10 _ _ _ Shared03.fact270 Shared03.fact186 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp70)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact99 : T1Space TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact100 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact101 : TopologyByExample.TDSpace (sp64) :=
  propLogic48 _ _ _ Shared02.fact54 fact100 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact102 : T1Space (sp64) :=
  propLogic48 _ _ _ Shared02.fact53 fact99 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact103 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact104 : TopologyByExample.KCSpace (sp64) :=
  propLogic48 _ _ _ Shared02.fact39 fact103 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact105 : T2Space (sp64) :=
  propLogic48 _ _ _ Shared02.fact38 fact98 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact106 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact107 : TopologyByExample.DSpace (sp64) :=
  propLogic48 _ _ _ Shared02.fact50 fact106 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact108 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact103 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact109 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic48 _ _ _ Shared02.fact49 fact108 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact110 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact111 : TopologyByExample.SoberSpace (sp64) :=
  propLogic48 _ _ _ Shared02.fact47 fact110 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact112 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic13 _ _ _ Shared02.fact28 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic13 _ _ _ Shared02.fact55 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact114 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic13 _ _ _ Shared02.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic13 _ _ _ Shared02.fact31 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact116 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic13 _ _ _ Shared02.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact117 : ¬(CompactSpace (sp64)) :=
  propLogic13 _ _ _ Shared02.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact118 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic13 _ _ _ Shared02.fact45 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact119 : ¬(PrespectralSpace (sp64)) :=
  propLogic13 _ _ _ Shared02.fact46 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact120 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact103 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact121 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic48 _ _ _ Shared02.fact40 fact120 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic13 _ _ _ Shared02.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact123 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact124 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact123 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact125 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact124 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact126 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact125 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic21 _ _ _ fact126 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact128 : ¬(Finite (sp64)) :=
  propLogic13 _ _ _ Shared02.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact129 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact130 : Countable (sp64) :=
  propLogic48 _ _ _ Shared02.fact29 fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact131 : ¬(FirstCountableTopology (sp64)) :=
  propLogic13 _ _ _ Shared02.fact27 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact132 : ¬(SecondCountableTopology (sp64)) :=
  propLogic13 _ _ _ Shared02.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact133 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact134 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic43 _ _ _ _ fact129 fact99 fact133 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty TopologyByExample.KirchSpace := by
  have h270 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h270
private theorem fact136 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h271 : Nonempty TopologyByExample.KirchSpace := condition135
  propLogic3 _ _ fact134 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact137 : ¬(BaireSpace (sp64)) :=
  propLogic21 _ _ _ fact136 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact138 : T0Space TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact139 : T0Space (sp64) :=
  propLogic48 _ _ _ Shared02.fact36 fact138 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact140 : TopologyByExample.TDSpace (sp34) :=
  propLogic49 _ _ _ Shared03.fact312 Shared02.fact890 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact141 : ¬(T1Space (sp34)) :=
  propLogic46 _ _ _ Shared02.fact893 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact142 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic46 _ _ _ Shared02.fact883 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact143 : ¬(T2Space (sp34)) :=
  propLogic46 _ _ _ Shared02.fact894 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact144 : TopologyByExample.DSpace (sp34) :=
  propLogic49 _ _ _ Shared03.fact321 Shared02.fact880 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact145 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic46 _ _ _ Shared02.fact895 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact146 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic46 _ _ _ Shared02.fact889 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact147 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic47 _ _ _ Shared03.fact299 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact148 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic47 _ _ _ Shared03.fact325 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact149 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic47 _ _ _ Shared03.fact306 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact150 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic47 _ _ _ Shared03.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact151 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic49 _ _ _ Shared03.fact317 Shared02.fact878 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact152 : ¬(CompactSpace (sp34)) :=
  propLogic47 _ _ _ Shared03.fact315 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact153 : LocallyCompactSpace (sp34) :=
  propLogic49 _ _ _ Shared03.fact316 Shared02.fact884 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact154 : ¬(PrespectralSpace (sp34)) :=
  propLogic47 _ _ _ Shared03.fact305 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact155 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic46 _ _ _ Shared02.fact876 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact156 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic47 _ _ _ Shared03.fact324 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic47 _ _ _ Shared03.fact304 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact158 : ¬(Finite (sp34)) :=
  propLogic47 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact159 : ¬(Countable (sp34)) :=
  propLogic47 _ _ _ Shared03.fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact160 : FirstCountableTopology (sp34) :=
  propLogic49 _ _ _ Shared03.fact323 Shared02.fact882 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact161 : ¬(SecondCountableTopology (sp34)) :=
  propLogic47 _ _ _ Shared03.fact326 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact162 : ¬(BaireSpace (sp34)) :=
  propLogic46 _ _ _ Shared02.fact874 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact163 : T0Space (sp34) :=
  propLogic49 _ _ _ Shared03.fact328 Shared02.fact891 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact164 : TopologyByExample.TDSpace (sp39) :=
  propLogic49 _ _ _ Shared03.fact312 Shared02.fact596 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact165 : T1Space (sp39) :=
  propLogic49 _ _ _ Shared03.fact295 Shared01.fact653 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact166 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic46 _ _ _ Shared01.fact637 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact167 : ¬(T2Space (sp39)) :=
  propLogic46 _ _ _ Shared01.fact655 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact168 : TopologyByExample.DSpace (sp39) :=
  propLogic49 _ _ _ Shared03.fact321 Shared02.fact574 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact169 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic46 _ _ _ Shared02.fact603 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact170 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic46 _ _ _ Shared02.fact593 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact171 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic47 _ _ _ Shared03.fact299 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact172 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact325 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact173 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact306 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact174 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact175 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic49 _ _ _ Shared03.fact317 Shared01.fact623 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact176 : ¬(CompactSpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact315 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact177 : LocallyCompactSpace (sp39) :=
  propLogic49 _ _ _ Shared03.fact316 Shared01.fact638 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact178 : ¬(PrespectralSpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact305 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact179 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic46 _ _ _ Shared02.fact568 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact324 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic47 _ _ _ Shared03.fact304 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact182 : ¬(Finite (sp39)) :=
  propLogic47 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact183 : ¬(Countable (sp39)) :=
  propLogic47 _ _ _ Shared03.fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact184 : FirstCountableTopology (sp39) :=
  propLogic49 _ _ _ Shared03.fact323 Shared02.fact581 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact185 : ¬(SecondCountableTopology (sp39)) :=
  propLogic47 _ _ _ Shared03.fact326 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact186 : ¬(BaireSpace (sp39)) :=
  propLogic46 _ _ _ Shared02.fact563 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact187 : T0Space (sp39) :=
  propLogic49 _ _ _ Shared03.fact328 Shared02.fact599 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact188 : ¬(TopologyByExample.TDSpace (sp63)) :=
  propLogic21 _ _ _ Shared01.fact937 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact189 : ¬(T1Space (sp63)) :=
  propLogic21 _ _ _ Shared01.fact940 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact190 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic21 _ _ _ Shared01.fact981 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact191 : ¬(T2Space (sp63)) :=
  propLogic21 _ _ _ Shared01.fact984 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact192 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic21 _ _ _ Shared03.fact526 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact193 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic21 _ _ _ Shared03.fact563 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact194 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic21 _ _ _ Shared03.fact564 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact195 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic13 _ _ _ Shared03.fact299 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact196 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact325 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact197 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact198 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact199 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic48 _ _ _ Shared03.fact317 Shared01.fact924 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact200 : ¬(CompactSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact315 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact201 : LocallyCompactSpace (sp63) :=
  propLogic48 _ _ _ Shared03.fact316 Shared01.fact923 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact202 : ¬(PrespectralSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact305 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact203 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic48 _ _ _ Shared03.fact314 Shared03.fact519 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact204 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact324 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact205 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic13 _ _ _ Shared03.fact304 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact206 : ¬(Finite (sp63)) :=
  propLogic13 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact207 : ¬(Countable (sp63)) :=
  propLogic13 _ _ _ Shared03.fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact208 : FirstCountableTopology (sp63) :=
  propLogic48 _ _ _ Shared03.fact323 Shared03.fact537 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact209 : ¬(SecondCountableTopology (sp63)) :=
  propLogic13 _ _ _ Shared03.fact326 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact210 : ¬(BaireSpace (sp63)) :=
  propLogic21 _ _ _ Shared01.fact918 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact211 : T0Space (sp63) :=
  propLogic48 _ _ _ Shared03.fact328 Shared03.fact562 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact212 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic46 _ _ _ Shared02.fact865 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact213 : ¬(T1Space (sp42)) :=
  propLogic46 _ _ _ Shared02.fact868 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact214 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic46 _ _ _ Shared02.fact860 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact215 : ¬(T2Space (sp42)) :=
  propLogic46 _ _ _ Shared02.fact869 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact216 : TopologyByExample.DSpace (sp42) :=
  propLogic49 _ _ _ Shared03.fact321 Shared02.fact855 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact217 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic46 _ _ _ Shared02.fact870 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact218 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic46 _ _ _ Shared02.fact864 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact219 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic47 _ _ _ Shared03.fact299 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact220 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic47 _ _ _ Shared03.fact325 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact221 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic47 _ _ _ Shared03.fact306 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact222 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic47 _ _ _ Shared03.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact223 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic49 _ _ _ Shared03.fact317 Shared02.fact852 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact224 : ¬(CompactSpace (sp42)) :=
  propLogic47 _ _ _ Shared03.fact315 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact225 : LocallyCompactSpace (sp42) :=
  propLogic49 _ _ _ Shared03.fact316 Shared02.fact861 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact226 : ¬(PrespectralSpace (sp42)) :=
  propLogic47 _ _ _ Shared03.fact305 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact227 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic49 _ _ _ Shared03.fact314 Shared02.fact847 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact228 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic47 _ _ _ Shared03.fact324 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic47 _ _ _ Shared03.fact304 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact230 : ¬(Finite (sp42)) :=
  propLogic47 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact231 : ¬(Countable (sp42)) :=
  propLogic47 _ _ _ Shared03.fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact232 : FirstCountableTopology (sp42) :=
  propLogic49 _ _ _ Shared03.fact323 Shared02.fact859 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact233 : ¬(SecondCountableTopology (sp42)) :=
  propLogic47 _ _ _ Shared03.fact326 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact234 : ¬(BaireSpace (sp42)) :=
  propLogic46 _ _ _ Shared02.fact844 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact235 : T0Space (sp42) :=
  propLogic49 _ _ _ Shared03.fact328 Shared02.fact866 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact236 : TopologyByExample.TDSpace (sp47) :=
  propLogic48 _ _ _ Shared03.fact312 Shared00.fact401 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact237 : ¬(T1Space (sp47)) :=
  propLogic21 _ _ _ Shared00.fact404 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact238 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic21 _ _ _ Shared00.fact394 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact239 : ¬(T2Space (sp47)) :=
  propLogic21 _ _ _ Shared00.fact405 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact240 : TopologyByExample.DSpace (sp47) :=
  propLogic48 _ _ _ Shared03.fact321 Shared00.fact386 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact241 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic21 _ _ _ Shared00.fact406 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact242 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic21 _ _ _ Shared00.fact400 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact243 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic13 _ _ _ Shared03.fact299 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact244 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic13 _ _ _ Shared03.fact325 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact245 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact246 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic13 _ _ _ Shared03.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact247 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic48 _ _ _ Shared03.fact317 Shared00.fact384 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact248 : ¬(CompactSpace (sp47)) :=
  propLogic13 _ _ _ Shared03.fact315 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact249 : LocallyCompactSpace (sp47) :=
  propLogic48 _ _ _ Shared03.fact316 Shared00.fact395 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact250 : ¬(PrespectralSpace (sp47)) :=
  propLogic13 _ _ _ Shared03.fact305 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact251 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic48 _ _ _ Shared03.fact314 Shared00.fact379 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact252 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic13 _ _ _ Shared03.fact324 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact253 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic13 _ _ _ Shared03.fact304 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact254 : ¬(Finite (sp47)) :=
  propLogic13 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact255 : ¬(Countable (sp47)) :=
  propLogic13 _ _ _ Shared03.fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact256 : FirstCountableTopology (sp47) :=
  propLogic48 _ _ _ Shared03.fact323 Shared00.fact393 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact257 : ¬(SecondCountableTopology (sp47)) :=
  propLogic13 _ _ _ Shared03.fact326 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact258 : ¬(BaireSpace (sp47)) :=
  propLogic21 _ _ _ Shared00.fact375 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact259 : T0Space (sp47) :=
  propLogic48 _ _ _ Shared03.fact328 Shared00.fact403 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact260 : TopologyByExample.TDSpace (sp68) :=
  propLogic20 _ _ _ Shared03.fact312 Shared03.fact826 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact261 : T1Space (sp68) :=
  propLogic20 _ _ _ Shared03.fact295 Shared03.fact782 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact262 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact823 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact263 : ¬(T2Space (sp68)) :=
  propLogic14 _ _ _ Shared03.fact838 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact264 : TopologyByExample.DSpace (sp68) :=
  propLogic20 _ _ _ Shared03.fact321 Shared03.fact783 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact265 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact784 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact266 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact785 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact267 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic14 _ _ _ Shared03.fact778 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact268 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact827 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact269 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact787 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact270 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact786 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact271 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic20 _ _ _ Shared03.fact317 Shared03.fact806 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact272 : ¬(CompactSpace (sp68)) :=
  propLogic19 _ _ _ Shared03.fact315 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact273 : LocallyCompactSpace (sp68) :=
  propLogic20 _ _ _ Shared03.fact316 Shared03.fact805 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact274 : ¬(PrespectralSpace (sp68)) :=
  propLogic19 _ _ _ Shared03.fact305 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact275 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic20 _ _ _ Shared03.fact314 Shared02.fact247 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact276 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic19 _ _ _ Shared03.fact324 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact277 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact843 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact278 : ¬(Finite (sp68)) :=
  propLogic14 _ _ _ Shared03.fact819 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact279 : ¬(Countable (sp68)) :=
  propLogic19 _ _ _ Shared03.fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact280 : FirstCountableTopology (sp68) :=
  propLogic20 _ _ _ Shared03.fact323 Shared02.fact263 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact281 : ¬(SecondCountableTopology (sp68)) :=
  propLogic19 _ _ _ Shared03.fact326 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact282 : ¬(BaireSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact792 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact283 : T0Space (sp68) :=
  propLogic20 _ _ _ Shared03.fact328 Shared03.fact834 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact284 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic16 _ _ fact188 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition285 : Nonempty TopologyByExample.LongRay := by
  have h570 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h570
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition286 : Nonempty (sp63) := by
  have h571 : Nonempty TopologyByExample.LongRay := condition285
  let : Nonempty TopologyByExample.LongRay := h571
  have h569 : Nonempty (sp63) := inferInstance
  exact h569
private theorem fact287 : ¬(T1Space (sp37)) :=
  have _h572 : Nonempty (sp63) := condition286
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact288 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h575 : Nonempty (sp63) := condition286
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact289 : ¬(T2Space (sp37)) :=
  have _h578 : Nonempty (sp63) := condition286
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact290 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic16 _ _ fact192 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact291 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic16 _ _ fact193 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact292 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic16 _ _ fact194 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact293 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic16 _ _ fact195 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact294 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic16 _ _ fact196 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact295 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic16 _ _ fact197 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact296 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic16 _ _ fact198 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact297 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic6 _ _ fact199 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact298 : CompactSpace (sp37) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact299 : LocallyCompactSpace (sp37) :=
  propLogic6 _ _ fact201 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact300 : ¬(PrespectralSpace (sp37)) :=
  propLogic16 _ _ fact202 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact301 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic6 _ _ fact203 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact302 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic16 _ _ fact204 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact303 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h607 : Nonempty (sp63) := condition286
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact304 : ¬(Finite (sp37)) :=
  propLogic16 _ _ fact206 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact305 : ¬(Countable (sp37)) :=
  propLogic16 _ _ fact207 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact306 : FirstCountableTopology (sp37) :=
  propLogic6 _ _ fact208 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact307 : ¬(SecondCountableTopology (sp37)) :=
  propLogic16 _ _ fact209 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact308 : ¬(BaireSpace (sp37)) :=
  propLogic16 _ _ fact210 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact309 : T0Space (sp37) :=
  propLogic6 _ _ fact211 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact310 : TopologyByExample.TDSpace (sp48) :=
  propLogic6 _ _ fact260 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition311 : Nonempty (sp68) := by
  have h625 : Nonempty TopologyByExample.LongRay := condition285
  let : Nonempty TopologyByExample.LongRay := h625
  have h624 : Nonempty (sp68) := inferInstance
  exact h624
private theorem fact312 : ¬(T1Space (sp48)) :=
  have _h626 : Nonempty (sp68) := condition311
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact313 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h629 : Nonempty (sp68) := condition311
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact314 : ¬(T2Space (sp48)) :=
  have _h632 : Nonempty (sp68) := condition311
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact315 : TopologyByExample.DSpace (sp48) :=
  propLogic6 _ _ fact264 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact316 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic16 _ _ fact265 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact317 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic16 _ _ fact266 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact318 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic16 _ _ fact267 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact319 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic16 _ _ fact268 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact320 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic16 _ _ fact269 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact321 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic16 _ _ fact270 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact322 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic6 _ _ fact271 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact323 : CompactSpace (sp48) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact324 : LocallyCompactSpace (sp48) :=
  propLogic6 _ _ fact273 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact325 : ¬(PrespectralSpace (sp48)) :=
  propLogic16 _ _ fact274 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact326 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic6 _ _ fact275 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact327 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic16 _ _ fact276 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact328 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h661 : Nonempty (sp68) := condition311
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact329 : ¬(Finite (sp48)) :=
  propLogic16 _ _ fact278 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact330 : ¬(Countable (sp48)) :=
  propLogic16 _ _ fact279 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact331 : FirstCountableTopology (sp48) :=
  propLogic6 _ _ fact280 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact332 : ¬(SecondCountableTopology (sp48)) :=
  propLogic16 _ _ fact281 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact333 : ¬(BaireSpace (sp48)) :=
  propLogic16 _ _ fact282 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact334 : T0Space (sp48) :=
  propLogic6 _ _ fact283 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact335 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h676 : Nonempty (sp70) := condition24
  have _h677 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared03.fact267 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact336 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h680 : Nonempty (sp70) := condition24
  have _h681 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic24 _ _ _ _ _ Shared03.fact287 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact337 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h684 : Nonempty (sp70) := condition24
  have _h685 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared03.fact266 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact338 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h688 : Nonempty (sp70) := condition24
  have _h689 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared03.fact272 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact339 : ¬(PrespectralSpace (sp51)) :=
  have _h692 : Nonempty (sp70) := condition24
  have _h693 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared03.fact265 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact340 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h696 : Nonempty (sp70) := condition24
  have _h697 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared03.fact284 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact341 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h700 : Nonempty (sp70) := condition24
  have _h701 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared03.fact292 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact342 : ¬(Finite (sp51)) :=
  have _h704 : Nonempty (sp70) := condition24
  have _h705 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared03.fact285 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact343 : ¬(Countable (sp51)) :=
  have _h708 : Nonempty (sp70) := condition24
  have _h709 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared03.fact282 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact344 : FirstCountableTopology (sp70) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact345 : FirstCountableTopology (sp51) :=
  propLogic9 _ _ _ fact344 Shared03.fact699 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact346 : SecondCountableTopology (sp70) :=
  have h716 : Finite Bool := inferInstance
  let : Finite Bool := h716
  have h717 : Countable Bool := (by
    let I := Bool
    let h_finite := h716
    exact (inferInstance))
  let : Countable Bool := h717
  (by
    let I := Bool
    let h_finite := h716
    let h_countable := h717
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact347 : SecondCountableTopology (sp51) :=
  propLogic9 _ _ _ fact346 Shared03.fact707 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp70)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact348 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic46 _ _ _ Shared02.fact865 («conditional_rule.sum-t-d» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact349 : ¬(T1Space (sp29)) :=
  propLogic46 _ _ _ Shared02.fact868 («conditional_rule.sum-t1» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact350 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic47 _ _ _ Shared03.fact286 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact351 : ¬(T2Space (sp29)) :=
  propLogic47 _ _ _ Shared03.fact290 («conditional_rule.sum-t2» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact352 : TopologyByExample.DSpace (sp29) :=
  propLogic49 _ _ _ Shared03.fact283 Shared02.fact855 («conditional_rule.sum-d-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic46 _ _ _ Shared02.fact870 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic46 _ _ _ Shared02.fact864 («conditional_rule.sum-sober» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact355 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic47 _ _ _ Shared03.fact267 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic47 _ _ _ Shared03.fact287 («conditional_rule.sum-scott» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic47 _ _ _ Shared03.fact266 («conditional_rule.sum-b-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic47 _ _ _ Shared03.fact272 («conditional_rule.sum-c-space» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic49 _ _ _ Shared03.fact280 Shared02.fact852 («conditional_rule.sum-core-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact360 : ¬(CompactSpace (sp29)) :=
  propLogic47 _ _ _ Shared03.fact276 («conditional_rule.sum-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact361 : LocallyCompactSpace (sp29) :=
  propLogic49 _ _ _ Shared03.fact279 Shared02.fact861 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact362 : ¬(PrespectralSpace (sp29)) :=
  propLogic47 _ _ _ Shared03.fact265 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact363 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic47 _ _ _ Shared03.fact273 («conditional_rule.sum-coherent» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact364 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic47 _ _ _ Shared03.fact284 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact365 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic47 _ _ _ Shared03.fact292 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact366 : ¬(Finite (sp29)) :=
  propLogic47 _ _ _ Shared03.fact285 («conditional_rule.sum-finite» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact367 : ¬(Countable (sp29)) :=
  propLogic47 _ _ _ Shared03.fact282 («conditional_rule.sum-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact368 : FirstCountableTopology (sp29) :=
  propLogic49 _ _ _ fact344 Shared02.fact859 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact369 : SecondCountableTopology (sp29) :=
  propLogic49 _ _ _ fact346 Shared02.fact863 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact370 : ¬(BaireSpace (sp29)) :=
  propLogic46 _ _ _ Shared02.fact844 («conditional_rule.sum-baire» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact371 : T0Space (sp29) :=
  propLogic49 _ _ _ Shared03.fact289 Shared02.fact866 («conditional_rule.sum-t0» (X := (sp70)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact372 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact76 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact373 : ¬(T1Space (sp5)) :=
  propLogic47 _ _ _ Shared03.fact1219 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact374 : ¬(TopologyByExample.KCSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact1210 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact375 : ¬(T2Space (sp5)) :=
  propLogic47 _ _ _ Shared03.fact1221 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact376 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic46 _ _ _ Shared03.fact696 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact377 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic46 _ _ _ fact376 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact378 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic46 _ _ _ Shared03.fact719 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact379 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic46 _ _ _ fact378 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact380 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic46 _ _ _ Shared03.fact711 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact381 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic46 _ _ _ fact380 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact382 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic47 _ _ _ Shared03.fact77 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact383 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic46 _ _ _ Shared03.fact706 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact384 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic46 _ _ _ fact383 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact385 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic46 _ _ _ Shared03.fact683 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact386 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic46 _ _ _ fact385 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact387 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic46 _ _ _ Shared03.fact686 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact388 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic46 _ _ _ fact387 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact389 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic49 _ _ _ Shared03.fact113 Shared03.fact693 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact390 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic49 _ _ _ Shared03.fact110 fact389 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact391 : ¬(CompactSpace (sp24)) :=
  propLogic47 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact392 : ¬(CompactSpace (sp5)) :=
  propLogic46 _ _ _ fact391 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact393 : LocallyCompactSpace (sp24) :=
  propLogic49 _ _ _ Shared03.fact112 Shared03.fact703 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact394 : LocallyCompactSpace (sp5) :=
  propLogic49 _ _ _ Shared03.fact109 fact393 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact395 : PrespectralSpace (sp24) :=
  propLogic49 _ _ _ Shared03.fact886 Shared03.fact692 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact396 : PrespectralSpace (sp5) :=
  propLogic49 _ _ _ Shared03.fact666 fact395 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact397 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic46 _ _ _ Shared03.fact687 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact398 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic46 _ _ _ fact397 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact399 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic47 _ _ _ Shared03.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact400 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic46 _ _ _ fact399 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact401 : ¬(ZeroDimensionalSpace (sp5)) :=
  propLogic47 _ _ _ Shared03.fact1225 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact402 : ¬(Finite (sp5)) :=
  propLogic47 _ _ _ Shared03.fact143 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact403 : ¬(Countable (sp24)) :=
  propLogic46 _ _ _ Shared03.fact695 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact404 : ¬(Countable (sp5)) :=
  propLogic46 _ _ _ fact403 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact405 : FirstCountableTopology (sp24) :=
  propLogic49 _ _ _ Shared03.fact892 Shared03.fact700 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact406 : FirstCountableTopology (sp5) :=
  propLogic49 _ _ _ Shared03.fact673 fact405 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact407 : SecondCountableTopology (sp24) :=
  propLogic49 _ _ _ Shared03.fact901 Shared03.fact708 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact408 : SecondCountableTopology (sp5) :=
  propLogic49 _ _ _ Shared03.fact672 fact407 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact409 : ¬(BaireSpace (sp24)) :=
  propLogic46 _ _ _ Shared03.fact685 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact410 : ¬(BaireSpace (sp5)) :=
  propLogic46 _ _ _ fact409 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact411 : T0Space (sp24) :=
  propLogic49 _ _ _ Shared03.fact183 Shared03.fact714 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact412 : T0Space (sp5) :=
  propLogic49 _ _ _ Shared03.fact75 fact411 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact413 : TopologyByExample.TDSpace (sp24) :=
  propLogic49 _ _ _ Shared03.fact905 Shared03.fact713 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact414 : ¬(T1Space (sp24)) :=
  propLogic47 _ _ _ Shared03.fact910 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact415 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic47 _ _ _ Shared03.fact898 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact416 : ¬(T2Space (sp24)) :=
  propLogic47 _ _ _ Shared03.fact915 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact417 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic46 _ _ _ Shared03.fact682 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact418 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic47 _ _ _ Shared03.fact897 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact419 : ¬(Finite (sp24)) :=
  propLogic47 _ _ _ Shared03.fact890 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact420 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic13 _ _ _ Shared02.fact865 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact421 : ¬(T1Space (sp8)) :=
  propLogic13 _ _ _ Shared02.fact868 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact422 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic13 _ _ _ Shared02.fact860 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact423 : ¬(T2Space (sp8)) :=
  propLogic13 _ _ _ Shared02.fact869 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact424 : TopologyByExample.DSpace (sp50) :=
  propLogic10 _ _ _ Shared03.fact888 Shared03.fact626 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact425 : TopologyByExample.DSpace (sp8) :=
  propLogic48 _ _ _ Shared02.fact855 fact424 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact426 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic13 _ _ _ Shared02.fact870 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact427 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic13 _ _ _ Shared02.fact864 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact428 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic13 _ _ _ Shared02.fact842 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact429 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic13 _ _ _ Shared02.fact862 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact430 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic13 _ _ _ Shared02.fact843 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact431 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic13 _ _ _ Shared02.fact845 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact432 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic10 _ _ _ Shared03.fact113 Shared03.fact623 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact433 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic48 _ _ _ Shared02.fact852 fact432 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition434 : Nonempty TopologyByExample.KhalimskyLine := by
  have h893 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h893
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition435 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h895 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h895
private theorem fact436 : ¬(CompactSpace (sp50)) :=
  have _h894 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h896 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic19 _ _ _ Shared03.fact102 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact437 : ¬(CompactSpace (sp8)) :=
  propLogic21 _ _ _ fact436 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact438 : LocallyCompactSpace (sp50) :=
  propLogic10 _ _ _ Shared03.fact112 Shared03.fact622 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact439 : LocallyCompactSpace (sp8) :=
  propLogic48 _ _ _ Shared02.fact861 fact438 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact440 : PrespectralSpace (sp50) :=
  propLogic10 _ _ _ Shared03.fact886 Shared03.fact620 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact441 : PrespectralSpace (sp8) :=
  propLogic48 _ _ _ Shared02.fact851 fact440 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact442 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h909 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h910 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic44 _ _ _ _ _ Shared03.fact618 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact443 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic21 _ _ _ fact442 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact444 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h915 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h916 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic14 _ _ _ Shared03.fact704 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact445 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic21 _ _ _ fact444 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic13 _ _ _ Shared02.fact871 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact447 : ¬(Finite (sp8)) :=
  propLogic13 _ _ _ Shared02.fact856 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact448 : ¬(Countable (sp50)) :=
  have _h925 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h926 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic14 _ _ _ Shared03.fact694 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact449 : ¬(Countable (sp8)) :=
  propLogic21 _ _ _ fact448 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact450 : FirstCountableTopology (sp50) :=
  propLogic10 _ _ _ Shared03.fact892 Shared03.fact671 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact451 : FirstCountableTopology (sp8) :=
  propLogic48 _ _ _ Shared02.fact859 fact450 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact452 : SecondCountableTopology (sp50) :=
  propLogic10 _ _ _ Shared03.fact901 Shared03.fact670 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact453 : SecondCountableTopology (sp8) :=
  propLogic48 _ _ _ Shared02.fact863 fact452 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact454 : ¬(BaireSpace (sp8)) :=
  propLogic13 _ _ _ Shared02.fact844 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact455 : T0Space (sp50) :=
  propLogic10 _ _ _ Shared03.fact183 Shared03.fact635 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact456 : T0Space (sp8) :=
  propLogic48 _ _ _ Shared02.fact866 fact455 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact457 : TopologyByExample.TDSpace (sp32) :=
  propLogic49 _ _ _ Shared03.fact905 Shared02.fact596 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact458 : ¬(T1Space (sp32)) :=
  propLogic47 _ _ _ Shared03.fact910 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact459 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic47 _ _ _ Shared03.fact898 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact460 : ¬(T2Space (sp32)) :=
  propLogic47 _ _ _ Shared03.fact915 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact461 : TopologyByExample.DSpace (sp32) :=
  propLogic49 _ _ _ Shared03.fact888 Shared02.fact574 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact462 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact603 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact463 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact593 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact464 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic46 _ _ _ Shared02.fact557 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact465 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact589 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact466 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact561 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact467 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact565 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact468 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic49 _ _ _ Shared03.fact113 Shared01.fact623 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact469 : ¬(CompactSpace (sp32)) :=
  propLogic47 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact470 : LocallyCompactSpace (sp32) :=
  propLogic49 _ _ _ Shared03.fact112 Shared01.fact638 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact471 : PrespectralSpace (sp32) :=
  propLogic49 _ _ _ Shared03.fact886 Shared01.fact618 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact472 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact568 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact473 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic47 _ _ _ Shared03.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact474 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic47 _ _ _ Shared03.fact897 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact475 : ¬(Finite (sp32)) :=
  propLogic47 _ _ _ Shared03.fact890 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact476 : ¬(Countable (sp32)) :=
  propLogic46 _ _ _ Shared02.fact571 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact477 : FirstCountableTopology (sp32) :=
  propLogic49 _ _ _ Shared03.fact892 Shared02.fact581 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact478 : SecondCountableTopology (sp32) :=
  propLogic49 _ _ _ Shared03.fact901 Shared02.fact591 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact479 : ¬(BaireSpace (sp32)) :=
  propLogic46 _ _ _ Shared02.fact563 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact480 : T0Space (sp32) :=
  propLogic49 _ _ _ Shared03.fact183 Shared02.fact599 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact481 : TopologyByExample.TDSpace (sp61) :=
  propLogic48 _ _ _ Shared03.fact260 Shared03.fact712 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact482 : ¬(T1Space (sp61)) :=
  propLogic21 _ _ _ Shared03.fact715 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact483 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact1037 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact484 : ¬(T2Space (sp61)) :=
  propLogic21 _ _ _ Shared03.fact1050 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact485 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact138 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact486 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact709 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact487 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact710 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact488 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic13 _ _ _ Shared03.fact233 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact489 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact261 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact490 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact239 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact491 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact238 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact492 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact493 : ¬(CompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact245 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact494 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact495 : ¬(PrespectralSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact496 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic48 _ _ _ Shared03.fact242 Shared03.fact1202 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact497 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact259 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact498 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact499 : ¬(Finite (sp61)) :=
  propLogic13 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact500 : ¬(Countable (sp61)) :=
  propLogic13 _ _ _ Shared03.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact501 : FirstCountableTopology (sp61) :=
  propLogic48 _ _ _ Shared03.fact258 Shared03.fact699 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact502 : SecondCountableTopology (sp61) :=
  propLogic48 _ _ _ Shared03.fact257 Shared03.fact707 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact503 : ¬(BaireSpace (sp61)) :=
  propLogic21 _ _ _ Shared03.fact684 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact504 : T0Space (sp61) :=
  propLogic48 _ _ _ Shared03.fact262 Shared03.fact188 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact505 : TopologyByExample.TDSpace (sp36) :=
  propLogic6 _ _ fact481 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition506 : Nonempty (sp61) := by
  have h1043 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h1043
  have h1042 : Nonempty (sp61) := inferInstance
  exact h1042
private theorem fact507 : ¬(T1Space (sp36)) :=
  have _h1044 : Nonempty (sp61) := condition506
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact508 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1047 : Nonempty (sp61) := condition506
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact509 : ¬(T2Space (sp36)) :=
  have _h1050 : Nonempty (sp61) := condition506
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact510 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic16 _ _ fact485 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact511 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic16 _ _ fact486 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact512 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic16 _ _ fact487 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact513 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic16 _ _ fact488 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact514 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic16 _ _ fact489 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact515 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic16 _ _ fact490 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact516 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic16 _ _ fact491 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact517 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic16 _ _ fact492 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact518 : CompactSpace (sp36) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact519 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic16 _ _ fact494 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact520 : ¬(PrespectralSpace (sp36)) :=
  propLogic16 _ _ fact495 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact521 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic6 _ _ fact496 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact522 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic16 _ _ fact497 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact523 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1079 : Nonempty (sp61) := condition506
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact524 : ¬(Finite (sp36)) :=
  propLogic16 _ _ fact499 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact525 : ¬(Countable (sp36)) :=
  propLogic16 _ _ fact500 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact526 : FirstCountableTopology (sp36) :=
  propLogic6 _ _ fact501 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact527 : SecondCountableTopology (sp36) :=
  propLogic6 _ _ fact502 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact528 : ¬(BaireSpace (sp36)) :=
  propLogic16 _ _ fact503 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact529 : T0Space (sp36) :=
  propLogic6 _ _ fact504 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact530 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact531 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1096 : Nonempty TopologyByExample.KirchSpace := condition135
  propLogic1 _ _ fact133 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact532 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic65 _ _ _ fact530 fact531 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact533 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic12 _ _ _ fact99 fact532 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact534 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact100 fact533 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact535 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic28 _ _ _ fact98 fact124 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact536 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact535 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact537 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact536 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact538 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact537 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact539 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic35 _ _ _ fact110 fact536 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact540 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact541 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic126 _ _ _ _ fact540 fact98 fact124 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact542 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact541 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact543 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact536 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact544 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact545 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic127 _ _ _ fact133 fact531 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact546 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic12 _ _ _ fact138 fact545 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact547 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic36 _ _ _ fact129 fact540 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact548 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic47 _ _ _ Shared03.fact76 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact549 : ¬(T1Space (sp13)) :=
  propLogic47 _ _ _ Shared03.fact1219 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact550 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic47 _ _ _ Shared03.fact1210 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact551 : ¬(T2Space (sp13)) :=
  propLogic47 _ _ _ Shared03.fact1221 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact552 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact675 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact553 : ¬(TopologyByExample.DSpace (sp13)) :=
  propLogic46 _ _ _ fact552 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact554 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact686 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact555 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic46 _ _ _ fact554 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact556 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact683 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact557 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic46 _ _ _ fact556 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact558 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic47 _ _ _ Shared03.fact77 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact559 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact680 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact560 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic46 _ _ _ fact559 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact561 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact665 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact562 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic46 _ _ _ fact561 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact563 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact667 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact564 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic46 _ _ _ fact563 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact565 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic49 _ _ _ Shared03.fact113 Shared01.fact673 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact566 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic49 _ _ _ Shared03.fact110 fact565 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact567 : ¬(CompactSpace (sp40)) :=
  propLogic47 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact568 : ¬(CompactSpace (sp13)) :=
  propLogic46 _ _ _ fact567 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact569 : LocallyCompactSpace (sp40) :=
  propLogic49 _ _ _ Shared03.fact112 Shared01.fact678 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact570 : LocallyCompactSpace (sp13) :=
  propLogic49 _ _ _ Shared03.fact109 fact569 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact571 : PrespectralSpace (sp40) :=
  propLogic49 _ _ _ Shared03.fact886 Shared01.fact672 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact572 : PrespectralSpace (sp13) :=
  propLogic49 _ _ _ Shared03.fact666 fact571 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact573 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic49 _ _ _ Shared03.fact1179 Shared01.fact669 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact574 : TopologyByExample.CoherentSpace (sp13) :=
  propLogic49 _ _ _ Shared03.fact1178 fact573 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact575 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic47 _ _ _ Shared03.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact576 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic46 _ _ _ fact575 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact577 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic47 _ _ _ Shared03.fact1225 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact578 : ¬(Finite (sp13)) :=
  propLogic47 _ _ _ Shared03.fact143 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact579 : Countable (sp40) :=
  propLogic49 _ _ _ Shared03.fact129 Shared01.fact674 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact580 : Countable (sp13) :=
  propLogic49 _ _ _ Shared03.fact128 fact579 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact581 : FirstCountableTopology (sp40) :=
  propLogic49 _ _ _ Shared03.fact892 Shared01.fact677 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact582 : FirstCountableTopology (sp13) :=
  propLogic49 _ _ _ Shared03.fact673 fact581 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact583 : SecondCountableTopology (sp40) :=
  propLogic49 _ _ _ Shared03.fact901 Shared01.fact682 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact584 : SecondCountableTopology (sp13) :=
  propLogic49 _ _ _ Shared03.fact672 fact583 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact585 : ¬(BaireSpace (sp40)) :=
  propLogic46 _ _ _ Shared01.fact666 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact586 : ¬(BaireSpace (sp13)) :=
  propLogic46 _ _ _ fact585 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact587 : T0Space (sp40) :=
  propLogic49 _ _ _ Shared03.fact183 Shared01.fact685 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact588 : T0Space (sp13) :=
  propLogic49 _ _ _ Shared03.fact75 fact587 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact589 : TopologyByExample.TDSpace (sp40) :=
  propLogic49 _ _ _ Shared03.fact905 Shared01.fact684 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact590 : ¬(T1Space (sp40)) :=
  propLogic47 _ _ _ Shared03.fact910 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact591 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic47 _ _ _ Shared03.fact898 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact592 : ¬(T2Space (sp40)) :=
  propLogic47 _ _ _ Shared03.fact915 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact593 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic46 _ _ _ Shared01.fact662 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact594 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic47 _ _ _ Shared03.fact897 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact595 : ¬(Finite (sp40)) :=
  propLogic47 _ _ _ Shared03.fact890 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact596 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact865 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact597 : ¬(T1Space (sp38)) :=
  propLogic47 _ _ _ Shared03.fact910 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact598 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic47 _ _ _ Shared03.fact898 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact599 : ¬(T2Space (sp38)) :=
  propLogic47 _ _ _ Shared03.fact915 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact600 : TopologyByExample.DSpace (sp38) :=
  propLogic49 _ _ _ Shared03.fact888 Shared02.fact855 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact601 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact870 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact602 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact864 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact603 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic46 _ _ _ Shared02.fact842 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact862 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact843 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact606 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact845 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic49 _ _ _ Shared03.fact113 Shared02.fact852 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : ¬(CompactSpace (sp38)) :=
  propLogic47 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact609 : LocallyCompactSpace (sp38) :=
  propLogic49 _ _ _ Shared03.fact112 Shared02.fact861 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact610 : PrespectralSpace (sp38) :=
  propLogic49 _ _ _ Shared03.fact886 Shared02.fact851 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact611 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic49 _ _ _ Shared03.fact1179 Shared02.fact847 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact612 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic47 _ _ _ Shared03.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact613 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic47 _ _ _ Shared03.fact897 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact614 : ¬(Finite (sp38)) :=
  propLogic47 _ _ _ Shared03.fact890 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact615 : Countable (sp38) :=
  propLogic49 _ _ _ Shared03.fact129 Shared02.fact853 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact616 : FirstCountableTopology (sp38) :=
  propLogic49 _ _ _ Shared03.fact892 Shared02.fact859 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact617 : SecondCountableTopology (sp38) :=
  propLogic49 _ _ _ Shared03.fact901 Shared02.fact863 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact618 : ¬(BaireSpace (sp38)) :=
  propLogic46 _ _ _ Shared02.fact844 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact619 : T0Space (sp38) :=
  propLogic49 _ _ _ Shared03.fact183 Shared02.fact866 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact620 : TopologyByExample.TDSpace (sp67) :=
  propLogic20 _ _ _ Shared03.fact905 Shared03.fact826 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact621 : ¬(T1Space (sp67)) :=
  propLogic19 _ _ _ Shared03.fact910 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact622 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact823 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact623 : ¬(T2Space (sp67)) :=
  propLogic14 _ _ _ Shared03.fact838 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact624 : TopologyByExample.DSpace (sp67) :=
  propLogic20 _ _ _ Shared03.fact888 Shared03.fact783 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact625 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact784 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact626 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact785 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact627 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic14 _ _ _ Shared03.fact778 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact628 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact827 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact629 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact787 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact630 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact786 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact631 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic20 _ _ _ Shared03.fact113 Shared03.fact806 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact632 : ¬(CompactSpace (sp67)) :=
  propLogic19 _ _ _ Shared03.fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact633 : LocallyCompactSpace (sp67) :=
  propLogic20 _ _ _ Shared03.fact112 Shared03.fact805 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact634 : PrespectralSpace (sp67) :=
  propLogic20 _ _ _ Shared03.fact886 Shared03.fact802 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact635 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic20 _ _ _ Shared03.fact1179 Shared02.fact247 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact636 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic19 _ _ _ Shared03.fact159 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact637 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact843 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact638 : ¬(Finite (sp67)) :=
  propLogic14 _ _ _ Shared03.fact819 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact639 : Countable (sp67) :=
  propLogic20 _ _ _ Shared03.fact129 Shared03.fact789 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact640 : FirstCountableTopology (sp67) :=
  propLogic20 _ _ _ Shared03.fact892 Shared02.fact263 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact641 : SecondCountableTopology (sp67) :=
  propLogic20 _ _ _ Shared03.fact901 Shared03.fact841 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact642 : ¬(BaireSpace (sp67)) :=
  propLogic14 _ _ _ Shared03.fact792 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact643 : T0Space (sp67) :=
  propLogic20 _ _ _ Shared03.fact183 Shared03.fact834 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact644 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic47 _ _ _ Shared03.fact76 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact645 : ¬(T1Space (sp26)) :=
  propLogic47 _ _ _ Shared03.fact1219 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact646 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic47 _ _ _ Shared03.fact1210 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact647 : ¬(T2Space (sp26)) :=
  propLogic47 _ _ _ Shared03.fact1221 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact648 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic46 _ _ _ Shared03.fact1159 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact649 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic46 _ _ _ Shared03.fact1173 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact650 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic46 _ _ _ Shared03.fact1169 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact651 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic47 _ _ _ Shared03.fact77 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact652 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic49 _ _ _ Shared03.fact1213 Shared03.fact1167 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact653 : TopologyByExample.BSpace (sp58) :=
  propLogic48 _ _ _ Shared03.fact880 Shared03.fact1197 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact654 : TopologyByExample.BSpace (sp26) :=
  propLogic49 _ _ _ Shared03.fact107 fact653 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact655 : TopologyByExample.CSpace (sp58) :=
  propLogic48 _ _ _ Shared03.fact884 Shared03.fact1200 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact656 : TopologyByExample.CSpace (sp26) :=
  propLogic49 _ _ _ Shared03.fact108 fact655 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact657 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic49 _ _ _ Shared03.fact110 Shared03.fact1158 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact658 : ¬(CompactSpace (sp26)) :=
  propLogic46 _ _ _ Shared03.fact1156 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact659 : LocallyCompactSpace (sp26) :=
  propLogic49 _ _ _ Shared03.fact109 Shared03.fact1163 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact660 : PrespectralSpace (sp26) :=
  propLogic49 _ _ _ Shared03.fact666 Shared03.fact1157 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact661 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic48 _ _ _ Shared03.fact1179 Shared03.fact1202 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact662 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic49 _ _ _ Shared03.fact1178 fact661 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact663 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic46 _ _ _ Shared03.fact1164 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact664 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic47 _ _ _ Shared03.fact1225 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact665 : ¬(Finite (sp26)) :=
  propLogic47 _ _ _ Shared03.fact143 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact666 : Countable (sp58) :=
  propLogic48 _ _ _ Shared03.fact129 Shared03.fact133 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact667 : Countable (sp26) :=
  propLogic49 _ _ _ Shared03.fact128 fact666 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact668 : FirstCountableTopology (sp26) :=
  propLogic49 _ _ _ Shared03.fact673 Shared03.fact1161 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact669 : SecondCountableTopology (sp26) :=
  propLogic49 _ _ _ Shared03.fact672 Shared03.fact1168 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact670 : ¬(BaireSpace (sp26)) :=
  propLogic46 _ _ _ Shared03.fact1155 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact671 : T0Space (sp26) :=
  propLogic49 _ _ _ Shared03.fact75 Shared03.fact1170 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact672 : TopologyByExample.TDSpace (sp58) :=
  propLogic48 _ _ _ Shared03.fact905 Shared03.fact712 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact673 : AlexandrovDiscrete (sp58) :=
  propLogic48 _ _ _ Shared03.fact111 Shared03.fact121 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic16 _ _ fact596 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition675 : Nonempty (sp38) := by
  have h1382 : Nonempty TopologyByExample.KhalimskyLine := condition434
  let : Nonempty TopologyByExample.KhalimskyLine := h1382
  have h1381 : Nonempty (sp38) := inferInstance
  exact h1381
private theorem fact676 : ¬(T1Space (sp16)) :=
  have _h1383 : Nonempty (sp38) := condition675
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact677 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1386 : Nonempty (sp38) := condition675
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact678 : ¬(T2Space (sp16)) :=
  have _h1389 : Nonempty (sp38) := condition675
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact679 : TopologyByExample.DSpace (sp16) :=
  propLogic6 _ _ fact600 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact680 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic16 _ _ fact601 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact681 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic16 _ _ fact602 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact682 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic16 _ _ fact603 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact683 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic16 _ _ fact604 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact684 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic16 _ _ fact605 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact685 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic16 _ _ fact606 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact686 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic6 _ _ fact607 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact687 : CompactSpace (sp16) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact688 : LocallyCompactSpace (sp16) :=
  propLogic6 _ _ fact609 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact689 : PrespectralSpace (sp16) :=
  propLogic6 _ _ fact610 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact690 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic6 _ _ fact611 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact691 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic16 _ _ fact612 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact692 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1418 : Nonempty (sp38) := condition675
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact693 : ¬(Finite (sp16)) :=
  propLogic16 _ _ fact614 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact694 : Countable (sp16) :=
  propLogic6 _ _ fact615 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact695 : FirstCountableTopology (sp16) :=
  propLogic6 _ _ fact616 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact696 : SecondCountableTopology (sp16) :=
  propLogic6 _ _ fact617 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact697 : ¬(BaireSpace (sp16)) :=
  propLogic16 _ _ fact618 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact698 : T0Space (sp16) :=
  propLogic6 _ _ fact619 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact699 : TopologyByExample.TDSpace (sp44) :=
  propLogic6 _ _ fact620 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition700 : Nonempty (sp67) := by
  have h1436 : Nonempty TopologyByExample.KhalimskyLine := condition434
  let : Nonempty TopologyByExample.KhalimskyLine := h1436
  have h1435 : Nonempty (sp67) := inferInstance
  exact h1435
private theorem fact701 : ¬(T1Space (sp44)) :=
  have _h1437 : Nonempty (sp67) := condition700
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact702 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1440 : Nonempty (sp67) := condition700
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact703 : ¬(T2Space (sp44)) :=
  have _h1443 : Nonempty (sp67) := condition700
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact704 : TopologyByExample.DSpace (sp44) :=
  propLogic6 _ _ fact624 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact705 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic16 _ _ fact625 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact706 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic16 _ _ fact626 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact707 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic16 _ _ fact627 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact708 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic16 _ _ fact628 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact709 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic16 _ _ fact629 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact710 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic16 _ _ fact630 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact711 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic6 _ _ fact631 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact712 : CompactSpace (sp44) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact713 : LocallyCompactSpace (sp44) :=
  propLogic6 _ _ fact633 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact714 : PrespectralSpace (sp44) :=
  propLogic6 _ _ fact634 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact715 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic6 _ _ fact635 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact716 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic16 _ _ fact636 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact717 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1472 : Nonempty (sp67) := condition700
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact718 : ¬(Finite (sp44)) :=
  propLogic16 _ _ fact638 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact719 : Countable (sp44) :=
  propLogic6 _ _ fact639 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact720 : FirstCountableTopology (sp44) :=
  propLogic6 _ _ fact640 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact721 : SecondCountableTopology (sp44) :=
  propLogic6 _ _ fact641 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact722 : ¬(BaireSpace (sp44)) :=
  propLogic16 _ _ fact642 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact723 : T0Space (sp44) :=
  propLogic6 _ _ fact643 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact724 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic16 _ _ fact644 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition725 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1490 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1490
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition726 : Nonempty (sp26) := by
  have h1491 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  let : Nonempty TopologyByExample.NatTopScottSpace := h1491
  have h1489 : Nonempty (sp26) := inferInstance
  exact h1489
private theorem fact727 : ¬(T1Space (sp7)) :=
  have _h1492 : Nonempty (sp26) := condition726
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact728 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h1495 : Nonempty (sp26) := condition726
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact729 : ¬(T2Space (sp7)) :=
  have _h1498 : Nonempty (sp26) := condition726
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact730 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic16 _ _ fact648 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact731 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic16 _ _ fact649 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact732 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic16 _ _ fact650 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact733 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic16 _ _ fact651 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact734 : TopologyByExample.ScottTopologySpace (sp7) :=
  propLogic6 _ _ fact652 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact735 : TopologyByExample.BSpace (sp7) :=
  propLogic6 _ _ fact654 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact736 : TopologyByExample.CSpace (sp7) :=
  propLogic6 _ _ fact656 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact737 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic6 _ _ fact657 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact738 : CompactSpace (sp7) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact739 : LocallyCompactSpace (sp7) :=
  propLogic6 _ _ fact659 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact740 : PrespectralSpace (sp7) :=
  propLogic6 _ _ fact660 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact741 : TopologyByExample.CoherentSpace (sp7) :=
  propLogic6 _ _ fact662 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact742 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic16 _ _ fact663 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact743 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h1527 : Nonempty (sp26) := condition726
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact744 : ¬(Finite (sp7)) :=
  propLogic16 _ _ fact665 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact745 : Countable (sp7) :=
  propLogic6 _ _ fact667 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact746 : FirstCountableTopology (sp7) :=
  propLogic6 _ _ fact668 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact747 : SecondCountableTopology (sp7) :=
  propLogic6 _ _ fact669 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact748 : ¬(BaireSpace (sp7)) :=
  propLogic16 _ _ fact670 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact749 : T0Space (sp7) :=
  propLogic6 _ _ fact671 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact750 : TopologyByExample.TDSpace (sp30) :=
  propLogic6 _ _ fact672 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition751 : Nonempty (sp58) := by
  have h1545 : Nonempty TopologyByExample.KhalimskyLine := condition434
  let : Nonempty TopologyByExample.KhalimskyLine := h1545
  have h1544 : Nonempty (sp58) := inferInstance
  exact h1544
private theorem fact752 : ¬(T1Space (sp30)) :=
  have _h1546 : Nonempty (sp58) := condition751
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact753 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1549 : Nonempty (sp58) := condition751
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact754 : ¬(T2Space (sp30)) :=
  have _h1552 : Nonempty (sp58) := condition751
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact755 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic16 _ _ Shared03.fact1159 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact756 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic16 _ _ Shared03.fact1173 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact757 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic16 _ _ Shared03.fact1169 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact758 : AlexandrovDiscrete (sp30) :=
  propLogic6 _ _ fact673 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact759 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic6 _ _ Shared03.fact1167 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact760 : TopologyByExample.BSpace (sp30) :=
  propLogic6 _ _ fact653 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact761 : TopologyByExample.CSpace (sp30) :=
  propLogic6 _ _ fact655 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact762 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic6 _ _ Shared03.fact1158 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact763 : CompactSpace (sp30) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact764 : LocallyCompactSpace (sp30) :=
  propLogic6 _ _ Shared03.fact1163 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact765 : PrespectralSpace (sp30) :=
  propLogic6 _ _ Shared03.fact1157 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact766 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic6 _ _ fact661 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact767 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic16 _ _ Shared03.fact1164 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact768 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1581 : Nonempty (sp58) := condition751
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact769 : ¬(Finite (sp30)) :=
  propLogic16 _ _ Shared03.fact1160 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact770 : Countable (sp30) :=
  propLogic6 _ _ fact666 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact771 : FirstCountableTopology (sp30) :=
  propLogic6 _ _ Shared03.fact1161 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact772 : SecondCountableTopology (sp30) :=
  propLogic6 _ _ Shared03.fact1168 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact773 : ¬(BaireSpace (sp30)) :=
  propLogic16 _ _ Shared03.fact1155 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact774 : T0Space (sp30) :=
  propLogic6 _ _ Shared03.fact1170 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact775 : TopologyByExample.TDSpace (sp4) :=
  propLogic6 _ _ Shared01.fact1093 («conditional_rule.closed-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition776 : Nonempty (sp69) := by
  have h1599 : Nonempty (sp69) := inferInstance
  exact h1599
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition777 : Nonempty (sp21) := by
  have h1600 : Nonempty (sp69) := condition776
  let : Nonempty (sp69) := h1600
  have h1598 : Nonempty (sp21) := inferInstance
  exact h1598
private theorem fact778 : ¬(T1Space (sp4)) :=
  have _h1601 : Nonempty (sp21) := condition777
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp21)))
private theorem fact779 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1604 : Nonempty (sp21) := condition777
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp21)))
private theorem fact780 : ¬(T2Space (sp4)) :=
  have _h1607 : Nonempty (sp21) := condition777
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp21)))
private theorem fact781 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic16 _ _ Shared01.fact1087 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact782 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic16 _ _ fact31 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact783 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic16 _ _ fact33 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact784 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic15 _ _ fact36 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact785 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic25 _ _ _ fact38 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact786 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic16 _ _ fact49 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact787 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic16 _ _ fact51 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact788 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic6 _ _ Shared01.fact1085 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact789 : ¬(CompactSpace (sp4)) :=
  propLogic16 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact790 : LocallyCompactSpace (sp4) :=
  propLogic6 _ _ fact57 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact791 : ¬(PrespectralSpace (sp4)) :=
  propLogic16 _ _ fact58 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact792 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic16 _ _ fact60 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact793 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic16 _ _ fact65 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact794 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1636 : Nonempty (sp21) := condition777
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact795 : ¬(Finite (sp4)) :=
  propLogic16 _ _ fact69 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact796 : ¬(Countable (sp4)) :=
  propLogic16 _ _ fact74 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact797 : ¬(FirstCountableTopology (sp4)) :=
  propLogic16 _ _ fact79 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact798 : ¬(SecondCountableTopology (sp4)) :=
  propLogic16 _ _ fact82 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact799 : BaireSpace (sp4) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact800 : T0Space (sp4) :=
  propLogic6 _ _ Shared01.fact1097 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact801 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp18)) :=
  propLogic6 _ _ fact91 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition802 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1654 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1654
private theorem fact803 : ¬(TopologyByExample.TDSpace (sp52)) :=
  have _h1653 : Nonempty (sp70) := condition24
  have _h1655 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic21 _ _ _ Shared03.fact832 («conditional_rule.product-t-d» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact804 : ¬(T1Space (sp52)) :=
  have _h1658 : Nonempty (sp70) := condition24
  have _h1659 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic21 _ _ _ Shared03.fact836 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact805 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1662 : Nonempty (sp70) := condition24
  have _h1663 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic55 _ _ _ Shared03.fact286 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact806 : ¬(T2Space (sp52)) :=
  have _h1666 : Nonempty (sp70) := condition24
  have _h1667 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic13 _ _ _ Shared03.fact290 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact807 : TopologyByExample.DSpace (sp52) :=
  propLogic9 _ _ _ Shared03.fact283 Shared03.fact815 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact808 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic9 _ _ _ Shared03.fact291 Shared03.fact814 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact809 : TopologyByExample.SoberSpace (sp52) :=
  propLogic9 _ _ _ Shared03.fact288 Shared03.fact813 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact810 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h1676 : Nonempty (sp70) := condition24
  have _h1677 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic13 _ _ _ Shared03.fact267 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact811 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h1680 : Nonempty (sp70) := condition24
  have _h1681 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic24 _ _ _ _ _ Shared03.fact287 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact812 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h1684 : Nonempty (sp70) := condition24
  have _h1685 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic13 _ _ _ Shared03.fact266 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact813 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h1688 : Nonempty (sp70) := condition24
  have _h1689 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic13 _ _ _ Shared03.fact272 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact814 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic9 _ _ _ Shared03.fact280 Shared03.fact808 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact815 : ¬(CompactSpace (sp52)) :=
  have _h1694 : Nonempty (sp70) := condition24
  have _h1695 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic13 _ _ _ Shared03.fact276 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact816 : LocallyCompactSpace (sp52) :=
  propLogic9 _ _ _ Shared03.fact279 Shared03.fact807 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact817 : ¬(PrespectralSpace (sp52)) :=
  have _h1700 : Nonempty (sp70) := condition24
  have _h1701 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic13 _ _ _ Shared03.fact265 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact818 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h1704 : Nonempty (sp70) := condition24
  have _h1705 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic57 _ _ _ _ _ Shared03.fact273 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact819 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1708 : Nonempty (sp70) := condition24
  have _h1709 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic13 _ _ _ Shared03.fact284 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact820 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1712 : Nonempty (sp70) := condition24
  have _h1713 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic13 _ _ _ Shared03.fact292 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact821 : ¬(Finite (sp52)) :=
  have _h1716 : Nonempty (sp70) := condition24
  have _h1717 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic13 _ _ _ Shared03.fact285 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact822 : ¬(Countable (sp52)) :=
  have _h1720 : Nonempty (sp70) := condition24
  have _h1721 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic13 _ _ _ Shared03.fact282 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact823 : ¬(FirstCountableTopology (sp52)) :=
  have _h1724 : Nonempty (sp70) := condition24
  propLogic22 _ _ Shared03.fact821 («conditional_rule.product-first-countable-second-factor» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact824 : ¬(SecondCountableTopology (sp52)) :=
  have _h1727 : Nonempty (sp70) := condition24
  propLogic22 _ _ Shared03.fact829 («conditional_rule.product-second-countable-second-factor» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact825 : BaireSpace (sp52) :=
  have _h1730 : Nonempty (sp70) := condition24
  have _h1731 : Nonempty TopologyByExample.SpecRealSpace := condition802
  propLogic51 _ _ _ _ _ _ _ Shared03.fact269 Shared03.fact807 Shared03.fact814 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact826 : T0Space (sp52) :=
  propLogic9 _ _ _ Shared03.fact289 Shared03.fact812 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact827 : TopologyByExample.TDSpace (sp45) :=
  propLogic9 _ _ _ Shared01.fact1090 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition828 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1739 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1739
private theorem fact829 : ¬(T1Space (sp45)) :=
  have _h1738 : Nonempty (sp69) := condition776
  have _h1740 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic21 _ _ _ Shared03.fact405 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact830 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1743 : Nonempty (sp69) := condition776
  have _h1744 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic53 _ _ _ Shared03.fact400 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact831 : ¬(T2Space (sp45)) :=
  have _h1747 : Nonempty (sp69) := condition776
  have _h1748 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic21 _ _ _ Shared03.fact406 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact832 : TopologyByExample.DSpace (sp69) :=
  propLogic5 _ _ Shared01.fact1089 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp69)))
private theorem fact833 : TopologyByExample.DSpace (sp45) :=
  propLogic9 _ _ _ fact832 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact834 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic92 _ _ _ _ _ _ _ _ _ _ Shared01.fact1077 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact835 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic9 _ _ _ fact834 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact836 : TopologyByExample.SoberSpace (sp45) :=
  propLogic9 _ _ _ fact54 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact837 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h1761 : Nonempty (sp69) := condition776
  have _h1762 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ fact35 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact838 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h1765 : Nonempty (sp69) := condition776
  have _h1766 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic24 _ _ _ _ _ fact37 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact839 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h1769 : Nonempty (sp69) := condition776
  have _h1770 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ fact48 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact840 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h1773 : Nonempty (sp69) := condition776
  have _h1774 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ fact50 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact841 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic9 _ _ _ Shared01.fact1083 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact842 : CompactSpace (sp69) :=
  propLogic17 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact843 : CompactSpace (sp45) :=
  propLogic9 _ _ _ fact842 Shared03.fact395 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact844 : LocallyCompactSpace (sp45) :=
  propLogic9 _ _ _ fact55 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact845 : ¬(PrespectralSpace (sp45)) :=
  have _h1785 : Nonempty (sp69) := condition776
  have _h1786 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ fact47 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact846 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h1789 : Nonempty (sp69) := condition776
  have _h1790 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic52 _ _ _ _ _ Shared03.fact93 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact847 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h1793 : Nonempty (sp69) := condition776
  have _h1794 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ fact64 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact848 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1797 : Nonempty (sp69) := condition776
  have _h1798 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ fact46 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact849 : ¬(Finite (sp45)) :=
  have _h1801 : Nonempty (sp69) := condition776
  have _h1802 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ fact68 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact850 : ¬(Countable (sp45)) :=
  have _h1805 : Nonempty (sp69) := condition776
  have _h1806 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ fact73 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact851 : ¬(FirstCountableTopology (sp45)) :=
  have _h1809 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic22 _ _ fact78 («conditional_rule.product-first-countable-first-factor» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact852 : ¬(SecondCountableTopology (sp45)) :=
  have _h1812 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic22 _ _ fact81 («conditional_rule.product-second-countable-first-factor» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact853 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic9 _ _ _ Shared01.fact1080 Shared01.fact1079 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact854 : BaireSpace (sp69) :=
  propLogic74 _ _ fact853 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact855 : BaireSpace (sp45) :=
  have _h1819 : Nonempty (sp69) := condition776
  have _h1820 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic51 _ _ _ _ _ _ _ fact854 Shared03.fact115 Shared03.fact408 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact856 : T0Space (sp45) :=
  propLogic9 _ _ _ Shared01.fact1095 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact857 : TopologyByExample.TDSpace (sp56) :=
  propLogic6 _ _ Shared01.fact1090 («conditional_rule.open-extension-t-d» (X := (sp69)))
private theorem fact858 : ¬(T1Space (sp56)) :=
  have _h1827 : Nonempty (sp69) := condition776
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact859 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1830 : Nonempty (sp69) := condition776
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact860 : ¬(T2Space (sp56)) :=
  have _h1833 : Nonempty (sp69) := condition776
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact861 : TopologyByExample.DSpace (sp56) :=
  propLogic6 _ _ fact832 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact862 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic6 _ _ fact834 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact863 : TopologyByExample.SoberSpace (sp56) :=
  propLogic6 _ _ fact54 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact864 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic16 _ _ fact35 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact865 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic16 _ _ fact37 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact866 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic16 _ _ fact48 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact867 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic16 _ _ fact50 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact868 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic6 _ _ Shared01.fact1083 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact869 : CompactSpace (sp56) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact870 : LocallyCompactSpace (sp56) :=
  propLogic6 _ _ fact55 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact871 : ¬(PrespectralSpace (sp56)) :=
  propLogic16 _ _ fact47 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact872 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic88 _ _ _ _ _ _ _ _ _ _ Shared01.fact1077 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact873 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic6 _ _ fact872 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact874 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic16 _ _ fact64 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact875 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1864 : Nonempty (sp69) := condition776
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact876 : ¬(Finite (sp56)) :=
  propLogic16 _ _ fact68 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact877 : ¬(Countable (sp56)) :=
  propLogic16 _ _ fact73 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact878 : ¬(FirstCountableTopology (sp56)) :=
  propLogic16 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact879 : ¬(SecondCountableTopology (sp56)) :=
  propLogic16 _ _ fact81 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact880 : BaireSpace (sp56) :=
  propLogic6 _ _ fact854 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact881 : T0Space (sp56) :=
  propLogic6 _ _ Shared01.fact1095 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact882 : T2Space (sp69) :=
  propLogic108 _ _ _ Shared01.fact1077 Shared01.fact1079 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact883 : TopologyByExample.TDSpace (sp15) :=
  propLogic6 _ _ fact164 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition884 : Nonempty (sp39) := by
  have h1884 : Nonempty TopologyByExample.LongRay := condition285
  let : Nonempty TopologyByExample.LongRay := h1884
  have h1883 : Nonempty (sp39) := inferInstance
  exact h1883
private theorem fact885 : ¬(T1Space (sp15)) :=
  have _h1885 : Nonempty (sp39) := condition884
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact886 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h1888 : Nonempty (sp39) := condition884
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact887 : ¬(T2Space (sp15)) :=
  have _h1891 : Nonempty (sp39) := condition884
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact888 : TopologyByExample.DSpace (sp15) :=
  propLogic6 _ _ fact168 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact889 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic16 _ _ fact169 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact890 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic16 _ _ fact170 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact891 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic15 _ _ fact171 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact892 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic25 _ _ _ fact172 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact893 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic16 _ _ fact173 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact894 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic16 _ _ fact174 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact895 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic6 _ _ fact175 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact896 : ¬(CompactSpace (sp15)) :=
  propLogic16 _ _ fact176 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact897 : LocallyCompactSpace (sp15) :=
  propLogic6 _ _ fact177 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact898 : ¬(PrespectralSpace (sp15)) :=
  propLogic16 _ _ fact178 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact899 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic16 _ _ fact179 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact900 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic16 _ _ fact180 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact901 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h1920 : Nonempty (sp39) := condition884
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact902 : ¬(Finite (sp15)) :=
  propLogic16 _ _ fact182 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact903 : ¬(Countable (sp15)) :=
  propLogic16 _ _ fact183 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact904 : FirstCountableTopology (sp15) :=
  propLogic6 _ _ fact184 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact905 : ¬(SecondCountableTopology (sp15)) :=
  propLogic16 _ _ fact185 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact906 : BaireSpace (sp15) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact907 : T0Space (sp15) :=
  propLogic6 _ _ fact187 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact908 : TopologyByExample.TDSpace (sp53) :=
  propLogic9 _ _ _ Shared03.fact312 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact909 : ¬(T1Space (sp53)) :=
  have _h1937 : Nonempty TopologyByExample.LongRay := condition285
  have _h1938 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic21 _ _ _ Shared03.fact405 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact910 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1941 : Nonempty TopologyByExample.LongRay := condition285
  have _h1942 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic53 _ _ _ Shared03.fact400 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact911 : ¬(T2Space (sp53)) :=
  have _h1945 : Nonempty TopologyByExample.LongRay := condition285
  have _h1946 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic21 _ _ _ Shared03.fact406 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact912 : TopologyByExample.DSpace (sp53) :=
  propLogic9 _ _ _ Shared03.fact321 Shared03.fact397 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic9 _ _ _ Shared03.fact329 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : TopologyByExample.SoberSpace (sp53) :=
  propLogic9 _ _ _ Shared03.fact327 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h1955 : Nonempty TopologyByExample.LongRay := condition285
  have _h1956 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ Shared03.fact299 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact916 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h1959 : Nonempty TopologyByExample.LongRay := condition285
  have _h1960 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic24 _ _ _ _ _ Shared03.fact325 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h1963 : Nonempty TopologyByExample.LongRay := condition285
  have _h1964 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact918 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h1967 : Nonempty TopologyByExample.LongRay := condition285
  have _h1968 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ Shared03.fact313 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic9 _ _ _ Shared03.fact317 Shared03.fact116 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : ¬(CompactSpace (sp53)) :=
  have _h1973 : Nonempty TopologyByExample.LongRay := condition285
  have _h1974 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ Shared03.fact315 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : LocallyCompactSpace (sp53) :=
  propLogic9 _ _ _ Shared03.fact316 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : ¬(PrespectralSpace (sp53)) :=
  have _h1979 : Nonempty TopologyByExample.LongRay := condition285
  have _h1980 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ Shared03.fact305 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h1983 : Nonempty TopologyByExample.LongRay := condition285
  have _h1984 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic52 _ _ _ _ _ Shared03.fact93 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h1987 : Nonempty TopologyByExample.LongRay := condition285
  have _h1988 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ Shared03.fact324 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1991 : Nonempty TopologyByExample.LongRay := condition285
  have _h1992 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ Shared03.fact304 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : ¬(Finite (sp53)) :=
  have _h1995 : Nonempty TopologyByExample.LongRay := condition285
  have _h1996 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ Shared03.fact322 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact927 : ¬(Countable (sp53)) :=
  have _h1999 : Nonempty TopologyByExample.LongRay := condition285
  have _h2000 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic13 _ _ _ Shared03.fact320 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : FirstCountableTopology (sp53) :=
  propLogic9 _ _ _ Shared03.fact323 Shared03.fact399 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : ¬(SecondCountableTopology (sp53)) :=
  have _h2005 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic22 _ _ Shared03.fact326 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : BaireSpace (sp53) :=
  have _h2008 : Nonempty TopologyByExample.LongRay := condition285
  have _h2009 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition828
  propLogic51 _ _ _ _ _ _ _ Shared03.fact311 Shared03.fact115 Shared03.fact408 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : T0Space (sp53) :=
  propLogic9 _ _ _ Shared03.fact328 Shared03.fact184 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact932 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic72 _ _ Shared00.fact488 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact933 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic72 _ _ Shared00.fact456 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact934 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact933 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact935 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic72 _ _ Shared00.fact434 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact936 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact935 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact937 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition938 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := by
  have h2029 : Nonempty TopologyByExample.LongRay := condition285
  let : Nonempty TopologyByExample.LongRay := h2029
  have h2028 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  exact h2028
private theorem fact939 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) :=
  have _h2030 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition938
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact940 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic22 _ _ fact939 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact941 : ¬(T2Space (sp0)) :=
  propLogic33 _ _ _ fact937 fact940 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact942 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic72 _ _ Shared00.fact495 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact943 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic72 _ _ Shared00.fact484 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact944 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic22 _ _ Shared00.fact416 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact945 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic100 _ _ _ Shared00.fact475 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact946 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic72 _ _ Shared00.fact425 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact947 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic72 _ _ Shared00.fact429 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact948 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic40 _ _ Shared00.fact447 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact949 : CompactSpace (sp0) :=
  propLogic40 _ _ Shared00.fact435 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact950 : LocallyCompactSpace (sp0) :=
  propLogic40 _ _ Shared00.fact469 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact951 : ¬(PrespectralSpace (sp0)) :=
  propLogic72 _ _ Shared00.fact437 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact952 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic72 _ _ Shared00.fact472 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact953 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic33 _ _ _ fact950 fact951 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp0)))
private theorem fact954 : ¬(Finite (sp0)) :=
  propLogic72 _ _ Shared00.fact460 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact955 : ¬(Countable (sp0)) :=
  propLogic72 _ _ Shared00.fact452 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact956 : FirstCountableTopology (sp0) :=
  propLogic40 _ _ Shared00.fact466 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact957 : ¬(SecondCountableTopology (sp0)) :=
  propLogic72 _ _ Shared00.fact478 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact958 : BaireSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact959 : T0Space (sp0) :=
  propLogic40 _ _ Shared00.fact492 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))
private theorem fact960 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic16 _ _ fact188 («conditional_rule.closed-extension-t-d» (X := (sp63)))
private theorem fact961 : ¬(T1Space (sp35)) :=
  have _h2073 : Nonempty (sp63) := condition286
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp63)))
private theorem fact962 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2076 : Nonempty (sp63) := condition286
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp63)))
private theorem fact963 : ¬(T2Space (sp35)) :=
  have _h2079 : Nonempty (sp63) := condition286
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp63)))
private theorem fact964 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic16 _ _ fact192 («conditional_rule.closed-extension-d-space» (X := (sp63)))
private theorem fact965 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic16 _ _ fact193 («conditional_rule.closed-extension-well-filtered» (X := (sp63)))
private theorem fact966 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic16 _ _ fact194 («conditional_rule.closed-extension-sober» (X := (sp63)))
private theorem fact967 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic15 _ _ fact195 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp63)))
private theorem fact968 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic25 _ _ _ fact196 («conditional_rule.closed-extension-scott» (X := (sp63)))
private theorem fact969 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic16 _ _ fact197 («conditional_rule.closed-extension-b-space» (X := (sp63)))
private theorem fact970 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic16 _ _ fact198 («conditional_rule.closed-extension-c-space» (X := (sp63)))
private theorem fact971 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic6 _ _ fact199 («conditional_rule.closed-extension-core-compact» (X := (sp63)))
private theorem fact972 : ¬(CompactSpace (sp35)) :=
  propLogic16 _ _ fact200 («conditional_rule.closed-extension-compact» (X := (sp63)))
private theorem fact973 : LocallyCompactSpace (sp35) :=
  propLogic6 _ _ fact201 («conditional_rule.closed-extension-locally-compact» (X := (sp63)))
private theorem fact974 : ¬(PrespectralSpace (sp35)) :=
  propLogic16 _ _ fact202 («conditional_rule.closed-extension-compact-open-basis» (X := (sp63)))
private theorem fact975 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic6 _ _ fact203 («conditional_rule.closed-extension-coherent» (X := (sp63)))
private theorem fact976 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic16 _ _ fact204 («conditional_rule.closed-extension-noetherian» (X := (sp63)))
private theorem fact977 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2108 : Nonempty (sp63) := condition286
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact978 : ¬(Finite (sp35)) :=
  propLogic16 _ _ fact206 («conditional_rule.closed-extension-finite» (X := (sp63)))
private theorem fact979 : ¬(Countable (sp35)) :=
  propLogic16 _ _ fact207 («conditional_rule.closed-extension-countable» (X := (sp63)))
private theorem fact980 : FirstCountableTopology (sp35) :=
  propLogic6 _ _ fact208 («conditional_rule.closed-extension-first-countable» (X := (sp63)))
private theorem fact981 : ¬(SecondCountableTopology (sp35)) :=
  propLogic16 _ _ fact209 («conditional_rule.closed-extension-second-countable» (X := (sp63)))
private theorem fact982 : BaireSpace (sp35) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp63)))
private theorem fact983 : T0Space (sp35) :=
  propLogic6 _ _ fact211 («conditional_rule.closed-extension-t0» (X := (sp63)))
private theorem fact984 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic16 _ _ fact212 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition985 : Nonempty (sp42) := by
  have h2126 : Nonempty TopologyByExample.LongRay := condition285
  let : Nonempty TopologyByExample.LongRay := h2126
  have h2125 : Nonempty (sp42) := inferInstance
  exact h2125
private theorem fact986 : ¬(T1Space (sp19)) :=
  have _h2127 : Nonempty (sp42) := condition985
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact987 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2130 : Nonempty (sp42) := condition985
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact988 : ¬(T2Space (sp19)) :=
  have _h2133 : Nonempty (sp42) := condition985
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact989 : TopologyByExample.DSpace (sp19) :=
  propLogic6 _ _ fact216 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact990 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic16 _ _ fact217 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact991 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic16 _ _ fact218 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact992 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic15 _ _ fact219 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact993 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic25 _ _ _ fact220 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact994 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic16 _ _ fact221 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact995 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic16 _ _ fact222 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact996 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic6 _ _ fact223 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact997 : ¬(CompactSpace (sp19)) :=
  propLogic16 _ _ fact224 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact998 : LocallyCompactSpace (sp19) :=
  propLogic6 _ _ fact225 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact999 : ¬(PrespectralSpace (sp19)) :=
  propLogic16 _ _ fact226 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1000 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic6 _ _ fact227 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic16 _ _ fact228 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h2162 : Nonempty (sp42) := condition985
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1003 : ¬(Finite (sp19)) :=
  propLogic16 _ _ fact230 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1004 : ¬(Countable (sp19)) :=
  propLogic16 _ _ fact231 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1005 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ fact232 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1006 : ¬(SecondCountableTopology (sp19)) :=
  propLogic16 _ _ fact233 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1007 : BaireSpace (sp19) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1008 : T0Space (sp19) :=
  propLogic6 _ _ fact235 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1009 : TopologyByExample.TDSpace (sp46) :=
  propLogic6 _ _ fact260 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1010 : ¬(T1Space (sp46)) :=
  have _h2179 : Nonempty (sp68) := condition311
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2182 : Nonempty (sp68) := condition311
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1012 : ¬(T2Space (sp46)) :=
  have _h2185 : Nonempty (sp68) := condition311
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1013 : TopologyByExample.DSpace (sp46) :=
  propLogic6 _ _ fact264 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1014 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic16 _ _ fact265 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1015 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic16 _ _ fact266 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic15 _ _ fact267 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1017 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic25 _ _ _ fact268 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1018 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic16 _ _ fact269 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1019 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic16 _ _ fact270 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1020 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic6 _ _ fact271 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1021 : ¬(CompactSpace (sp46)) :=
  propLogic16 _ _ fact272 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1022 : LocallyCompactSpace (sp46) :=
  propLogic6 _ _ fact273 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1023 : ¬(PrespectralSpace (sp46)) :=
  propLogic16 _ _ fact274 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1024 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic6 _ _ fact275 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1025 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic16 _ _ fact276 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2214 : Nonempty (sp68) := condition311
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1027 : ¬(Finite (sp46)) :=
  propLogic16 _ _ fact278 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1028 : ¬(Countable (sp46)) :=
  propLogic16 _ _ fact279 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1029 : FirstCountableTopology (sp46) :=
  propLogic6 _ _ fact280 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1030 : ¬(SecondCountableTopology (sp46)) :=
  propLogic16 _ _ fact281 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1031 : BaireSpace (sp46) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1032 : T0Space (sp46) :=
  propLogic6 _ _ fact283 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1033 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact76 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1034 : ¬(T1Space (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1219 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1035 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1210 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1036 : ¬(T2Space (sp60)) :=
  propLogic21 _ _ _ Shared03.fact1221 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1037 : TopologyByExample.DSpace (sp60) :=
  propLogic48 _ _ _ Shared03.fact321 Shared03.fact656 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1038 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic48 _ _ _ Shared03.fact329 Shared03.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1039 : TopologyByExample.SoberSpace (sp60) :=
  propLogic48 _ _ _ Shared03.fact327 Shared03.fact657 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1040 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic13 _ _ _ Shared03.fact299 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1041 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact325 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1042 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact306 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1043 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact313 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1044 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic48 _ _ _ Shared03.fact317 Shared03.fact110 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1045 : ¬(CompactSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact315 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1046 : LocallyCompactSpace (sp60) :=
  propLogic48 _ _ _ Shared03.fact316 Shared03.fact109 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1047 : ¬(PrespectralSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact305 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1048 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic48 _ _ _ Shared03.fact314 Shared03.fact1178 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1049 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact324 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1050 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic13 _ _ _ Shared03.fact304 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1051 : ¬(Finite (sp60)) :=
  propLogic13 _ _ _ Shared03.fact322 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1052 : ¬(Countable (sp60)) :=
  propLogic13 _ _ _ Shared03.fact320 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1053 : FirstCountableTopology (sp60) :=
  propLogic48 _ _ _ Shared03.fact323 Shared03.fact673 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1054 : ¬(SecondCountableTopology (sp60)) :=
  propLogic13 _ _ _ Shared03.fact326 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1055 : BaireSpace (sp60) :=
  propLogic48 _ _ _ Shared03.fact311 Shared00.fact323 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1056 : T0Space (sp60) :=
  propLogic48 _ _ _ Shared03.fact328 Shared03.fact75 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1057 : TopologyByExample.TDSpace (sp65) :=
  propLogic40 _ _ Shared03.fact312 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1058 : ¬(T1Space (sp65)) :=
  have _h2279 : Nonempty TopologyByExample.LongRay := condition285
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1059 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2282 : Nonempty TopologyByExample.LongRay := condition285
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1060 : ¬(T2Space (sp65)) :=
  have _h2285 : Nonempty TopologyByExample.LongRay := condition285
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1061 : TopologyByExample.DSpace (sp65) :=
  propLogic40 _ _ Shared03.fact321 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1062 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic40 _ _ Shared03.fact329 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1063 : TopologyByExample.SoberSpace (sp65) :=
  propLogic40 _ _ Shared03.fact327 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1064 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic22 _ _ Shared03.fact299 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1065 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic100 _ _ _ Shared03.fact325 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1066 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic72 _ _ Shared03.fact306 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1067 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic72 _ _ Shared03.fact313 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1068 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic40 _ _ Shared03.fact317 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1069 : ¬(CompactSpace (sp65)) :=
  propLogic72 _ _ Shared03.fact315 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1070 : LocallyCompactSpace (sp65) :=
  propLogic40 _ _ Shared03.fact316 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1071 : ¬(PrespectralSpace (sp65)) :=
  propLogic72 _ _ Shared03.fact305 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1072 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic40 _ _ Shared03.fact314 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1073 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic72 _ _ Shared03.fact324 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1074 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2314 : Nonempty TopologyByExample.LongRay := condition285
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1075 : ¬(Finite (sp65)) :=
  propLogic72 _ _ Shared03.fact322 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1076 : ¬(Countable (sp65)) :=
  propLogic72 _ _ Shared03.fact320 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1077 : FirstCountableTopology (sp65) :=
  propLogic40 _ _ Shared03.fact323 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1078 : ¬(SecondCountableTopology (sp65)) :=
  propLogic72 _ _ Shared03.fact326 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1079 : BaireSpace (sp65) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1080 : T0Space (sp65) :=
  propLogic40 _ _ Shared03.fact328 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1081 : TopologyByExample.TDSpace (sp66) :=
  propLogic6 _ _ Shared03.fact312 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1082 : ¬(T1Space (sp66)) :=
  have _h2331 : Nonempty TopologyByExample.LongRay := condition285
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1083 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2334 : Nonempty TopologyByExample.LongRay := condition285
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1084 : ¬(T2Space (sp66)) :=
  have _h2337 : Nonempty TopologyByExample.LongRay := condition285
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1085 : TopologyByExample.DSpace (sp66) :=
  propLogic6 _ _ Shared03.fact321 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1086 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic6 _ _ Shared03.fact329 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1087 : TopologyByExample.SoberSpace (sp66) :=
  propLogic6 _ _ Shared03.fact327 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1088 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic16 _ _ Shared03.fact299 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1089 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic16 _ _ Shared03.fact325 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1090 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic16 _ _ Shared03.fact306 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1091 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic16 _ _ Shared03.fact313 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1092 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic6 _ _ Shared03.fact317 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1093 : CompactSpace (sp66) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1094 : LocallyCompactSpace (sp66) :=
  propLogic6 _ _ Shared03.fact316 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1095 : ¬(PrespectralSpace (sp66)) :=
  propLogic16 _ _ Shared03.fact305 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1096 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic6 _ _ Shared03.fact314 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1097 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic16 _ _ Shared03.fact324 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1098 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2366 : Nonempty TopologyByExample.LongRay := condition285
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1099 : ¬(Finite (sp66)) :=
  propLogic16 _ _ Shared03.fact322 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1100 : ¬(Countable (sp66)) :=
  propLogic16 _ _ Shared03.fact320 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1101 : FirstCountableTopology (sp66) :=
  propLogic6 _ _ Shared03.fact323 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1102 : ¬(SecondCountableTopology (sp66)) :=
  propLogic16 _ _ Shared03.fact326 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1103 : BaireSpace (sp66) :=
  propLogic6 _ _ Shared03.fact311 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1104 : T0Space (sp66) :=
  propLogic6 _ _ Shared03.fact328 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1105 : TopologyByExample.TDSpace (sp23) :=
  propLogic20 _ _ _ Shared03.fact260 Shared03.fact961 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1106 : ¬(T1Space (sp23)) :=
  propLogic14 _ _ _ Shared03.fact964 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1107 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic14 _ _ _ Shared03.fact952 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1108 : ¬(T2Space (sp23)) :=
  propLogic14 _ _ _ Shared03.fact965 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1109 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic14 _ _ _ Shared03.fact948 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1110 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic14 _ _ _ Shared03.fact966 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1111 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic14 _ _ _ Shared03.fact959 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1112 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic19 _ _ _ Shared03.fact233 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1113 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact261 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1114 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact239 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1115 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact238 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1116 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1117 : ¬(CompactSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact245 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1118 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1119 : ¬(PrespectralSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1120 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic14 _ _ _ Shared03.fact946 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1121 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact259 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1122 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1123 : ¬(Finite (sp23)) :=
  propLogic19 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1124 : ¬(Countable (sp23)) :=
  propLogic19 _ _ _ Shared03.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1125 : FirstCountableTopology (sp23) :=
  propLogic20 _ _ _ Shared03.fact258 Shared03.fact951 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1126 : SecondCountableTopology (sp23) :=
  propLogic20 _ _ _ Shared03.fact257 Shared03.fact955 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1127 : BaireSpace (sp23) :=
  propLogic20 _ _ _ Shared03.fact240 Shared03.fact945 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1128 : T0Space (sp23) :=
  propLogic20 _ _ _ Shared03.fact262 Shared03.fact962 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1129 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic14 _ _ _ Shared02.fact993 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1130 : ¬(T1Space (sp31)) :=
  propLogic14 _ _ _ Shared02.fact996 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1131 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic14 _ _ _ Shared02.fact984 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1132 : ¬(T2Space (sp31)) :=
  propLogic14 _ _ _ Shared02.fact998 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1133 : TopologyByExample.DSpace (sp31) :=
  propLogic20 _ _ _ Shared03.fact254 Shared02.fact978 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1134 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic20 _ _ _ Shared03.fact263 Shared02.fact1000 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1135 : TopologyByExample.SoberSpace (sp31) :=
  propLogic20 _ _ _ Shared03.fact249 Shared02.fact992 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1136 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic19 _ _ _ Shared03.fact233 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1137 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact261 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1138 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact239 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1139 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact238 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1140 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1141 : ¬(CompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact245 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1142 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1143 : ¬(PrespectralSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1144 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic14 _ _ _ Shared02.fact965 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1145 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact259 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1146 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1147 : ¬(Finite (sp31)) :=
  propLogic19 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1148 : ¬(Countable (sp31)) :=
  propLogic19 _ _ _ Shared03.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1149 : FirstCountableTopology (sp31) :=
  propLogic20 _ _ _ Shared03.fact258 Shared02.fact982 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1150 : SecondCountableTopology (sp31) :=
  propLogic20 _ _ _ Shared03.fact257 Shared02.fact990 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1151 : BaireSpace (sp31) :=
  propLogic20 _ _ _ Shared03.fact240 Shared02.fact958 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1152 : T0Space (sp31) :=
  propLogic20 _ _ _ Shared03.fact262 Shared02.fact995 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1153 : TopologyByExample.TDSpace (sp6) :=
  propLogic6 _ _ fact1105 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1154 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2481 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2481
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1155 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2482 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1154
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2482
  have h2483 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2483
  have h2480 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2480
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1156 : Nonempty (sp23) := by
  have h2484 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1155
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2484
  have h2479 : Nonempty (sp23) := inferInstance
  exact h2479
private theorem fact1157 : ¬(T1Space (sp6)) :=
  have _h2485 : Nonempty (sp23) := condition1156
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact1158 : ¬(TopologyByExample.KCSpace (sp6)) :=
  have _h2488 : Nonempty (sp23) := condition1156
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact1159 : ¬(T2Space (sp6)) :=
  have _h2491 : Nonempty (sp23) := condition1156
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact1160 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic16 _ _ fact1109 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact1161 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic16 _ _ fact1110 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact1162 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic16 _ _ fact1111 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact1163 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic16 _ _ fact1112 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact1164 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic16 _ _ fact1113 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact1165 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic16 _ _ fact1114 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact1166 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic16 _ _ fact1115 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact1167 : ¬(TopologyByExample.CoreCompactSpace (sp6)) :=
  propLogic16 _ _ fact1116 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact1168 : CompactSpace (sp6) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact1169 : ¬(LocallyCompactSpace (sp6)) :=
  propLogic16 _ _ fact1118 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact1170 : ¬(PrespectralSpace (sp6)) :=
  propLogic16 _ _ fact1119 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact1171 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic16 _ _ fact1120 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact1172 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic16 _ _ fact1121 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact1173 : ¬(ZeroDimensionalSpace (sp6)) :=
  have _h2520 : Nonempty (sp23) := condition1156
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1174 : ¬(Finite (sp6)) :=
  propLogic16 _ _ fact1123 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact1175 : ¬(Countable (sp6)) :=
  propLogic16 _ _ fact1124 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact1176 : FirstCountableTopology (sp6) :=
  propLogic6 _ _ fact1125 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact1177 : SecondCountableTopology (sp6) :=
  propLogic6 _ _ fact1126 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact1178 : BaireSpace (sp6) :=
  propLogic6 _ _ fact1127 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact1179 : T0Space (sp6) :=
  propLogic6 _ _ fact1128 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact1180 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic16 _ _ fact1129 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1181 : Nonempty TopologyByExample.Telophase := by
  have h2539 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2539
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1182 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2540 : Nonempty TopologyByExample.Telophase := condition1181
  let : Nonempty TopologyByExample.Telophase := h2540
  have h2541 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  let : Nonempty TopologyByExample.NatTopScottSpace := h2541
  have h2538 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2538
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1183 : Nonempty (sp31) := by
  have h2542 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1182
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2542
  have h2537 : Nonempty (sp31) := inferInstance
  exact h2537
private theorem fact1184 : ¬(T1Space (sp12)) :=
  have _h2543 : Nonempty (sp31) := condition1183
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact1185 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2546 : Nonempty (sp31) := condition1183
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact1186 : ¬(T2Space (sp12)) :=
  have _h2549 : Nonempty (sp31) := condition1183
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact1187 : TopologyByExample.DSpace (sp12) :=
  propLogic6 _ _ fact1133 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact1188 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic6 _ _ fact1134 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact1189 : TopologyByExample.SoberSpace (sp12) :=
  propLogic6 _ _ fact1135 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact1190 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic16 _ _ fact1136 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact1191 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic16 _ _ fact1137 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact1192 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic16 _ _ fact1138 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact1193 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic16 _ _ fact1139 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact1194 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic16 _ _ fact1140 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact1195 : CompactSpace (sp12) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact1196 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic16 _ _ fact1142 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact1197 : ¬(PrespectralSpace (sp12)) :=
  propLogic16 _ _ fact1143 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact1198 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic16 _ _ fact1144 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact1199 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic16 _ _ fact1145 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact1200 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2578 : Nonempty (sp31) := condition1183
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1201 : ¬(Finite (sp12)) :=
  propLogic16 _ _ fact1147 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact1202 : ¬(Countable (sp12)) :=
  propLogic16 _ _ fact1148 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact1203 : FirstCountableTopology (sp12) :=
  propLogic6 _ _ fact1149 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact1204 : SecondCountableTopology (sp12) :=
  propLogic6 _ _ fact1150 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact1205 : BaireSpace (sp12) :=
  propLogic6 _ _ fact1151 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact1206 : T0Space (sp12) :=
  propLogic6 _ _ fact1152 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact1207 : TopologyByExample.TDSpace (sp25) :=
  propLogic6 _ _ Shared03.fact940 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1208 : Nonempty (sp51) := by
  have h2596 : Nonempty (sp70) := condition24
  let : Nonempty (sp70) := h2596
  have h2597 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h2597
  have h2595 : Nonempty (sp51) := inferInstance
  exact h2595
private theorem fact1209 : ¬(T1Space (sp25)) :=
  have _h2598 : Nonempty (sp51) := condition1208
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1210 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2601 : Nonempty (sp51) := condition1208
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1211 : ¬(T2Space (sp25)) :=
  have _h2604 : Nonempty (sp51) := condition1208
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1212 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic16 _ _ Shared03.fact939 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1213 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic16 _ _ fact30 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1214 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic16 _ _ fact32 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1215 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic15 _ _ fact335 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1216 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic25 _ _ _ fact336 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1217 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic16 _ _ fact337 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1218 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic16 _ _ fact338 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1219 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic6 _ _ Shared03.fact938 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1220 : ¬(CompactSpace (sp25)) :=
  propLogic16 _ _ fact52 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1221 : LocallyCompactSpace (sp25) :=
  propLogic6 _ _ fact56 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1222 : ¬(PrespectralSpace (sp25)) :=
  propLogic16 _ _ fact339 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1223 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic16 _ _ fact59 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1224 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic16 _ _ fact340 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1225 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2633 : Nonempty (sp51) := condition1208
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1226 : ¬(Finite (sp25)) :=
  propLogic16 _ _ fact342 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1227 : ¬(Countable (sp25)) :=
  propLogic16 _ _ fact343 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1228 : FirstCountableTopology (sp25) :=
  propLogic6 _ _ fact345 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1229 : SecondCountableTopology (sp25) :=
  propLogic6 _ _ fact347 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1230 : BaireSpace (sp25) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1231 : T0Space (sp25) :=
  propLogic6 _ _ Shared03.fact941 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1232 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic16 _ _ fact348 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1233 : Nonempty (sp29) := by
  have h2651 : Nonempty (sp70) := condition24
  let : Nonempty (sp70) := h2651
  have h2650 : Nonempty (sp29) := inferInstance
  exact h2650
private theorem fact1234 : ¬(T1Space (sp9)) :=
  have _h2652 : Nonempty (sp29) := condition1233
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1235 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2655 : Nonempty (sp29) := condition1233
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1236 : ¬(T2Space (sp9)) :=
  have _h2658 : Nonempty (sp29) := condition1233
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1237 : TopologyByExample.DSpace (sp9) :=
  propLogic6 _ _ fact352 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1238 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic16 _ _ fact353 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1239 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic16 _ _ fact354 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1240 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic15 _ _ fact355 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1241 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic25 _ _ _ fact356 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1242 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic16 _ _ fact357 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1243 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic16 _ _ fact358 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1244 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic6 _ _ fact359 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1245 : ¬(CompactSpace (sp9)) :=
  propLogic16 _ _ fact360 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1246 : LocallyCompactSpace (sp9) :=
  propLogic6 _ _ fact361 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1247 : ¬(PrespectralSpace (sp9)) :=
  propLogic16 _ _ fact362 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1248 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic16 _ _ fact363 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1249 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic16 _ _ fact364 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1250 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2687 : Nonempty (sp29) := condition1233
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1251 : ¬(Finite (sp9)) :=
  propLogic16 _ _ fact366 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1252 : ¬(Countable (sp9)) :=
  propLogic16 _ _ fact367 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1253 : FirstCountableTopology (sp9) :=
  propLogic6 _ _ fact368 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1254 : SecondCountableTopology (sp9) :=
  propLogic6 _ _ fact369 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1255 : BaireSpace (sp9) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1256 : T0Space (sp9) :=
  propLogic6 _ _ fact371 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1257 : ¬(TopologyByExample.TDSpace (sp49)) :=
  have _h2702 : Nonempty (sp70) := condition24
  have _h2703 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic21 _ _ _ Shared03.fact76 («conditional_rule.product-t-d» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1258 : ¬(T1Space (sp49)) :=
  have _h2706 : Nonempty (sp70) := condition24
  have _h2707 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic21 _ _ _ Shared03.fact1219 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1259 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2710 : Nonempty (sp70) := condition24
  have _h2711 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic55 _ _ _ Shared03.fact286 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1260 : ¬(T2Space (sp49)) :=
  have _h2714 : Nonempty (sp70) := condition24
  have _h2715 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic13 _ _ _ Shared03.fact290 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1261 : TopologyByExample.DSpace (sp49) :=
  propLogic9 _ _ _ Shared03.fact283 Shared03.fact656 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1262 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic9 _ _ _ Shared03.fact291 Shared03.fact658 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1263 : TopologyByExample.SoberSpace (sp49) :=
  propLogic9 _ _ _ Shared03.fact288 Shared03.fact657 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1264 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2724 : Nonempty (sp70) := condition24
  have _h2725 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic13 _ _ _ Shared03.fact267 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1265 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2728 : Nonempty (sp70) := condition24
  have _h2729 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic24 _ _ _ _ _ Shared03.fact287 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1266 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2732 : Nonempty (sp70) := condition24
  have _h2733 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic13 _ _ _ Shared03.fact266 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1267 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2736 : Nonempty (sp70) := condition24
  have _h2737 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic13 _ _ _ Shared03.fact272 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1268 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic9 _ _ _ Shared03.fact280 Shared03.fact110 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1269 : ¬(CompactSpace (sp49)) :=
  have _h2742 : Nonempty (sp70) := condition24
  have _h2743 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic13 _ _ _ Shared03.fact276 («conditional_rule.product-compact» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1270 : LocallyCompactSpace (sp49) :=
  propLogic9 _ _ _ Shared03.fact279 Shared03.fact109 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1271 : ¬(PrespectralSpace (sp49)) :=
  have _h2748 : Nonempty (sp70) := condition24
  have _h2749 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic13 _ _ _ Shared03.fact265 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1272 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h2752 : Nonempty (sp70) := condition24
  have _h2753 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic57 _ _ _ _ _ Shared03.fact273 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1273 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h2756 : Nonempty (sp70) := condition24
  have _h2757 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic13 _ _ _ Shared03.fact284 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1274 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2760 : Nonempty (sp70) := condition24
  have _h2761 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic13 _ _ _ Shared03.fact292 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1275 : ¬(Finite (sp49)) :=
  have _h2764 : Nonempty (sp70) := condition24
  have _h2765 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic13 _ _ _ Shared03.fact285 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1276 : ¬(Countable (sp49)) :=
  have _h2768 : Nonempty (sp70) := condition24
  have _h2769 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic13 _ _ _ Shared03.fact282 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1277 : FirstCountableTopology (sp49) :=
  propLogic9 _ _ _ fact344 Shared03.fact673 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1278 : SecondCountableTopology (sp49) :=
  propLogic9 _ _ _ fact346 Shared03.fact672 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1279 : BaireSpace (sp49) :=
  have _h2776 : Nonempty (sp70) := condition24
  have _h2777 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  propLogic51 _ _ _ _ _ _ _ Shared03.fact269 Shared03.fact109 Shared03.fact658 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1280 : T0Space (sp49) :=
  propLogic9 _ _ _ Shared03.fact289 Shared03.fact75 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1281 : TopologyByExample.TDSpace (sp54) :=
  propLogic40 _ _ Shared03.fact271 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact1282 : ¬(T1Space (sp54)) :=
  have _h2784 : Nonempty (sp70) := condition24
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact1283 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2787 : Nonempty (sp70) := condition24
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact1284 : ¬(T2Space (sp54)) :=
  have _h2790 : Nonempty (sp70) := condition24
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact1285 : TopologyByExample.DSpace (sp54) :=
  propLogic40 _ _ Shared03.fact283 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact1286 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic40 _ _ Shared03.fact291 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact1287 : TopologyByExample.SoberSpace (sp54) :=
  propLogic40 _ _ Shared03.fact288 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact1288 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic22 _ _ Shared03.fact267 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact1289 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic100 _ _ _ Shared03.fact287 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact1290 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic72 _ _ Shared03.fact266 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact1291 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic72 _ _ Shared03.fact272 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact1292 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic40 _ _ Shared03.fact280 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact1293 : ¬(CompactSpace (sp54)) :=
  propLogic72 _ _ Shared03.fact276 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact1294 : LocallyCompactSpace (sp54) :=
  propLogic40 _ _ Shared03.fact279 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact1295 : ¬(PrespectralSpace (sp54)) :=
  propLogic72 _ _ Shared03.fact265 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact1296 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic72 _ _ Shared03.fact273 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact1297 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic72 _ _ Shared03.fact284 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact1298 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2819 : Nonempty (sp70) := condition24
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact1299 : ¬(Finite (sp54)) :=
  propLogic72 _ _ Shared03.fact285 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact1300 : ¬(Countable (sp54)) :=
  propLogic72 _ _ Shared03.fact282 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact1301 : FirstCountableTopology (sp54) :=
  propLogic40 _ _ fact344 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact1302 : SecondCountableTopology (sp54) :=
  propLogic40 _ _ fact346 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact1303 : BaireSpace (sp54) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact1304 : T0Space (sp54) :=
  propLogic40 _ _ Shared03.fact289 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact1305 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic16 _ _ fact420 («conditional_rule.closed-extension-t-d» (X := (sp8)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1306 : Nonempty (CofiniteTopology ℕ) := by
  have h2839 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h2839
  have h2838 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h2839
    exact (inferInstance))
  exact h2838
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1307 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h2840 : Nonempty (CofiniteTopology ℕ) := condition1306
  let : Nonempty (CofiniteTopology ℕ) := h2840
  have h2841 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  let : Nonempty TopologyByExample.NatTopScottSpace := h2841
  have h2837 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2837
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1308 : Nonempty (sp8) := by
  have h2842 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1307
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2842
  have h2836 : Nonempty (sp8) := inferInstance
  exact h2836
private theorem fact1309 : ¬(T1Space (sp1)) :=
  have _h2843 : Nonempty (sp8) := condition1308
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp8)))
private theorem fact1310 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h2846 : Nonempty (sp8) := condition1308
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp8)))
private theorem fact1311 : ¬(T2Space (sp1)) :=
  have _h2849 : Nonempty (sp8) := condition1308
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp8)))
private theorem fact1312 : TopologyByExample.DSpace (sp1) :=
  propLogic6 _ _ fact425 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1313 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic16 _ _ fact426 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1314 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic16 _ _ fact427 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1315 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic15 _ _ fact428 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1316 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic25 _ _ _ fact429 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1317 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic16 _ _ fact430 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1318 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic16 _ _ fact431 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1319 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic6 _ _ fact433 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1320 : ¬(CompactSpace (sp1)) :=
  propLogic16 _ _ fact437 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1321 : LocallyCompactSpace (sp1) :=
  propLogic6 _ _ fact439 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1322 : PrespectralSpace (sp1) :=
  propLogic6 _ _ fact441 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1323 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic16 _ _ fact443 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1324 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic16 _ _ fact445 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1325 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h2878 : Nonempty (sp8) := condition1308
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp8)))
private theorem fact1326 : ¬(Finite (sp1)) :=
  propLogic16 _ _ fact447 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1327 : ¬(Countable (sp1)) :=
  propLogic16 _ _ fact449 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1328 : FirstCountableTopology (sp1) :=
  propLogic6 _ _ fact451 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1329 : SecondCountableTopology (sp1) :=
  propLogic6 _ _ fact453 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1330 : BaireSpace (sp1) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1331 : T0Space (sp1) :=
  propLogic6 _ _ fact456 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1332 : TopologyByExample.TDSpace (sp11) :=
  propLogic6 _ _ fact457 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1333 : Nonempty (sp32) := by
  have h2896 : Nonempty TopologyByExample.KhalimskyLine := condition434
  let : Nonempty TopologyByExample.KhalimskyLine := h2896
  have h2895 : Nonempty (sp32) := inferInstance
  exact h2895
private theorem fact1334 : ¬(T1Space (sp11)) :=
  have _h2897 : Nonempty (sp32) := condition1333
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1335 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2900 : Nonempty (sp32) := condition1333
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1336 : ¬(T2Space (sp11)) :=
  have _h2903 : Nonempty (sp32) := condition1333
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1337 : TopologyByExample.DSpace (sp11) :=
  propLogic6 _ _ fact461 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1338 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic16 _ _ fact462 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1339 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic16 _ _ fact463 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1340 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic15 _ _ fact464 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1341 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic25 _ _ _ fact465 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1342 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic16 _ _ fact466 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1343 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic16 _ _ fact467 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1344 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic6 _ _ fact468 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1345 : ¬(CompactSpace (sp11)) :=
  propLogic16 _ _ fact469 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1346 : LocallyCompactSpace (sp11) :=
  propLogic6 _ _ fact470 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1347 : PrespectralSpace (sp11) :=
  propLogic6 _ _ fact471 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1348 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic16 _ _ fact472 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1349 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic16 _ _ fact473 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1350 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2932 : Nonempty (sp32) := condition1333
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1351 : ¬(Finite (sp11)) :=
  propLogic16 _ _ fact475 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1352 : ¬(Countable (sp11)) :=
  propLogic16 _ _ fact476 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1353 : FirstCountableTopology (sp11) :=
  propLogic6 _ _ fact477 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1354 : SecondCountableTopology (sp11) :=
  propLogic6 _ _ fact478 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1355 : BaireSpace (sp11) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1356 : T0Space (sp11) :=
  propLogic6 _ _ fact480 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1357 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic47 _ _ _ Shared03.fact76 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1358 : ¬(T1Space (sp22)) :=
  propLogic47 _ _ _ Shared03.fact1219 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1359 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic47 _ _ _ Shared03.fact1210 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1360 : ¬(T2Space (sp22)) :=
  propLogic47 _ _ _ Shared03.fact1221 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1361 : TopologyByExample.DSpace (sp22) :=
  propLogic49 _ _ _ Shared03.fact656 fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1362 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic10 _ _ _ Shared03.fact917 Shared03.fact654 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1363 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic49 _ _ _ Shared03.fact658 fact1362 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1364 : TopologyByExample.SoberSpace (sp50) :=
  propLogic10 _ _ _ Shared03.fact903 Shared03.fact653 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1365 : TopologyByExample.SoberSpace (sp22) :=
  propLogic49 _ _ _ Shared03.fact657 fact1364 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1366 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic47 _ _ _ Shared03.fact77 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1367 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h2968 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h2969 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic61 _ _ _ _ _ Shared03.fact676 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1368 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic46 _ _ _ fact1367 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1369 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h2974 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h2975 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic14 _ _ _ Shared03.fact651 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1370 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic46 _ _ _ fact1369 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1371 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h2980 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h2981 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic14 _ _ _ Shared03.fact650 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1372 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic46 _ _ _ fact1371 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1373 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic49 _ _ _ Shared03.fact110 fact432 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1374 : ¬(CompactSpace (sp22)) :=
  propLogic46 _ _ _ fact436 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1375 : LocallyCompactSpace (sp22) :=
  propLogic49 _ _ _ Shared03.fact109 fact438 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1376 : PrespectralSpace (sp22) :=
  propLogic49 _ _ _ Shared03.fact666 fact440 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1377 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic46 _ _ _ fact442 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1378 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic46 _ _ _ fact444 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1379 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic47 _ _ _ Shared03.fact1225 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1380 : ¬(Finite (sp22)) :=
  propLogic47 _ _ _ Shared03.fact143 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1381 : ¬(Countable (sp22)) :=
  propLogic46 _ _ _ fact448 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1382 : FirstCountableTopology (sp22) :=
  propLogic49 _ _ _ Shared03.fact673 fact450 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1383 : SecondCountableTopology (sp22) :=
  propLogic49 _ _ _ Shared03.fact672 fact452 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1384 : BaireSpace (sp50) :=
  have _h3008 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h3009 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic58 _ _ _ _ _ _ _ Shared03.fact882 Shared03.fact622 Shared03.fact654 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1385 : BaireSpace (sp22) :=
  propLogic49 _ _ _ Shared00.fact323 fact1384 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1386 : T0Space (sp22) :=
  propLogic49 _ _ _ Shared03.fact75 fact455 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1387 : TopologyByExample.TDSpace (sp50) :=
  propLogic10 _ _ _ Shared03.fact905 Shared03.fact633 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1388 : ¬(T1Space (sp50)) :=
  have _h3017 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h3018 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic19 _ _ _ Shared03.fact910 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1389 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3021 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h3022 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic59 _ _ _ Shared03.fact701 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1390 : ¬(T2Space (sp50)) :=
  have _h3025 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h3026 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic14 _ _ _ Shared03.fact717 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1391 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h3029 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h3030 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic14 _ _ _ Shared03.fact648 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1392 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3033 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h3034 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic14 _ _ _ Shared03.fact646 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1393 : ¬(Finite (sp50)) :=
  have _h3037 : Nonempty TopologyByExample.KhalimskyLine := condition434
  have _h3038 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition435
  propLogic14 _ _ _ Shared03.fact697 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1394 : TopologyByExample.TDSpace (sp57) :=
  propLogic48 _ _ _ Shared03.fact260 Shared03.fact960 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1395 : ¬(T1Space (sp57)) :=
  propLogic21 _ _ _ Shared03.fact963 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1396 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact1241 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1397 : ¬(T2Space (sp57)) :=
  propLogic21 _ _ _ Shared03.fact1251 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1398 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact947 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1399 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact957 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1400 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic21 _ _ _ Shared03.fact958 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1401 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic13 _ _ _ Shared03.fact233 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1402 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic13 _ _ _ Shared03.fact261 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1403 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic13 _ _ _ Shared03.fact239 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1404 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic13 _ _ _ Shared03.fact238 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1405 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic13 _ _ _ Shared03.fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1406 : ¬(CompactSpace (sp57)) :=
  propLogic13 _ _ _ Shared03.fact245 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1407 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic13 _ _ _ Shared03.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1408 : ¬(PrespectralSpace (sp57)) :=
  propLogic13 _ _ _ Shared03.fact246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1409 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic48 _ _ _ Shared03.fact242 Shared02.fact1151 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1410 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic13 _ _ _ Shared03.fact259 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic13 _ _ _ Shared03.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1412 : ¬(Finite (sp57)) :=
  propLogic13 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1413 : ¬(Countable (sp57)) :=
  propLogic13 _ _ _ Shared03.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1414 : FirstCountableTopology (sp57) :=
  propLogic48 _ _ _ Shared03.fact258 Shared03.fact950 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1415 : SecondCountableTopology (sp57) :=
  propLogic48 _ _ _ Shared03.fact257 Shared03.fact954 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1416 : BaireSpace (sp57) :=
  propLogic48 _ _ _ Shared03.fact240 Shared03.fact943 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1417 : T0Space (sp57) :=
  propLogic48 _ _ _ Shared03.fact262 Shared03.fact956 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1418 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact76 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1419 : ¬(T1Space (sp59)) :=
  propLogic21 _ _ _ Shared03.fact1219 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic21 _ _ _ Shared03.fact1210 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1421 : ¬(T2Space (sp59)) :=
  propLogic21 _ _ _ Shared03.fact1221 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1422 : TopologyByExample.DSpace (sp59) :=
  propLogic48 _ _ _ Shared03.fact254 Shared03.fact656 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1423 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic48 _ _ _ Shared03.fact263 Shared03.fact658 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1424 : TopologyByExample.SoberSpace (sp59) :=
  propLogic48 _ _ _ Shared03.fact249 Shared03.fact657 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1425 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic13 _ _ _ Shared03.fact233 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1426 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact261 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1427 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact239 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1428 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact238 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1429 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact250 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1430 : ¬(CompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact245 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1431 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact237 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1432 : ¬(PrespectralSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact246 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1433 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic48 _ _ _ Shared03.fact242 Shared03.fact1178 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1434 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact259 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1435 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic13 _ _ _ Shared03.fact264 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1436 : ¬(Finite (sp59)) :=
  propLogic13 _ _ _ Shared03.fact256 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1437 : ¬(Countable (sp59)) :=
  propLogic13 _ _ _ Shared03.fact253 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1438 : FirstCountableTopology (sp59) :=
  propLogic48 _ _ _ Shared03.fact258 Shared03.fact673 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1439 : SecondCountableTopology (sp59) :=
  propLogic48 _ _ _ Shared03.fact257 Shared03.fact672 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1440 : BaireSpace (sp59) :=
  propLogic48 _ _ _ Shared03.fact240 Shared00.fact323 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1441 : T0Space (sp59) :=
  propLogic48 _ _ _ Shared03.fact262 Shared03.fact75 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1442 : TopologyByExample.TDSpace (sp28) :=
  propLogic6 _ _ fact1394 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1443 : Nonempty (sp57) := by
  have h3140 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1154
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3140
  have h3139 : Nonempty (sp57) := inferInstance
  exact h3139
private theorem fact1444 : ¬(T1Space (sp28)) :=
  have _h3141 : Nonempty (sp57) := condition1443
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1445 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h3144 : Nonempty (sp57) := condition1443
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1446 : ¬(T2Space (sp28)) :=
  have _h3147 : Nonempty (sp57) := condition1443
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1447 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic16 _ _ fact1398 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1448 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic16 _ _ fact1399 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1449 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic16 _ _ fact1400 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1450 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic16 _ _ fact1401 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1451 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic16 _ _ fact1402 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1452 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic16 _ _ fact1403 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1453 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic16 _ _ fact1404 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1454 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic16 _ _ fact1405 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1455 : CompactSpace (sp28) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1456 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic16 _ _ fact1407 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1457 : ¬(PrespectralSpace (sp28)) :=
  propLogic16 _ _ fact1408 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1458 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic6 _ _ fact1409 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1459 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic16 _ _ fact1410 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1460 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h3176 : Nonempty (sp57) := condition1443
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1461 : ¬(Finite (sp28)) :=
  propLogic16 _ _ fact1412 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1462 : ¬(Countable (sp28)) :=
  propLogic16 _ _ fact1413 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1463 : FirstCountableTopology (sp28) :=
  propLogic6 _ _ fact1414 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1464 : SecondCountableTopology (sp28) :=
  propLogic6 _ _ fact1415 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1465 : BaireSpace (sp28) :=
  propLogic6 _ _ fact1416 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1466 : T0Space (sp28) :=
  propLogic6 _ _ fact1417 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1467 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic16 _ _ fact1418 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1468 : Nonempty (sp59) := by
  have h3194 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  let : Nonempty TopologyByExample.NatTopScottSpace := h3194
  have h3193 : Nonempty (sp59) := inferInstance
  exact h3193
private theorem fact1469 : ¬(T1Space (sp33)) :=
  have _h3195 : Nonempty (sp59) := condition1468
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1470 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h3198 : Nonempty (sp59) := condition1468
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1471 : ¬(T2Space (sp33)) :=
  have _h3201 : Nonempty (sp59) := condition1468
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1472 : TopologyByExample.DSpace (sp33) :=
  propLogic6 _ _ fact1422 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1473 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic6 _ _ fact1423 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1474 : TopologyByExample.SoberSpace (sp33) :=
  propLogic6 _ _ fact1424 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1475 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic16 _ _ fact1425 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1476 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic16 _ _ fact1426 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1477 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic16 _ _ fact1427 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1478 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic16 _ _ fact1428 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1479 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic16 _ _ fact1429 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1480 : CompactSpace (sp33) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1481 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic16 _ _ fact1431 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1482 : ¬(PrespectralSpace (sp33)) :=
  propLogic16 _ _ fact1432 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1483 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic6 _ _ fact1433 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1484 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic16 _ _ fact1434 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1485 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3230 : Nonempty (sp59) := condition1468
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1486 : ¬(Finite (sp33)) :=
  propLogic16 _ _ fact1436 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1487 : ¬(Countable (sp33)) :=
  propLogic16 _ _ fact1437 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1488 : FirstCountableTopology (sp33) :=
  propLogic6 _ _ fact1438 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1489 : SecondCountableTopology (sp33) :=
  propLogic6 _ _ fact1439 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1490 : BaireSpace (sp33) :=
  propLogic6 _ _ fact1440 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1491 : T0Space (sp33) :=
  propLogic6 _ _ fact1441 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1492 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic16 _ _ fact548 («conditional_rule.closed-extension-t-d» (X := (sp13)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1493 : Nonempty (sp13) := by
  have h3248 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  let : Nonempty TopologyByExample.NatTopScottSpace := h3248
  have h3247 : Nonempty (sp13) := inferInstance
  exact h3247
private theorem fact1494 : ¬(T1Space (sp2)) :=
  have _h3249 : Nonempty (sp13) := condition1493
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp13)))
private theorem fact1495 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3252 : Nonempty (sp13) := condition1493
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp13)))
private theorem fact1496 : ¬(T2Space (sp2)) :=
  have _h3255 : Nonempty (sp13) := condition1493
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp13)))
private theorem fact1497 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic16 _ _ fact553 («conditional_rule.closed-extension-d-space» (X := (sp13)))
private theorem fact1498 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic16 _ _ fact555 («conditional_rule.closed-extension-well-filtered» (X := (sp13)))
private theorem fact1499 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic16 _ _ fact557 («conditional_rule.closed-extension-sober» (X := (sp13)))
private theorem fact1500 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic15 _ _ fact558 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp13)))
private theorem fact1501 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic25 _ _ _ fact560 («conditional_rule.closed-extension-scott» (X := (sp13)))
private theorem fact1502 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic16 _ _ fact562 («conditional_rule.closed-extension-b-space» (X := (sp13)))
private theorem fact1503 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic16 _ _ fact564 («conditional_rule.closed-extension-c-space» (X := (sp13)))
private theorem fact1504 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic6 _ _ fact566 («conditional_rule.closed-extension-core-compact» (X := (sp13)))
private theorem fact1505 : ¬(CompactSpace (sp2)) :=
  propLogic16 _ _ fact568 («conditional_rule.closed-extension-compact» (X := (sp13)))
private theorem fact1506 : LocallyCompactSpace (sp2) :=
  propLogic6 _ _ fact570 («conditional_rule.closed-extension-locally-compact» (X := (sp13)))
private theorem fact1507 : PrespectralSpace (sp2) :=
  propLogic6 _ _ fact572 («conditional_rule.closed-extension-compact-open-basis» (X := (sp13)))
private theorem fact1508 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic6 _ _ fact574 («conditional_rule.closed-extension-coherent» (X := (sp13)))
private theorem fact1509 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic16 _ _ fact576 («conditional_rule.closed-extension-noetherian» (X := (sp13)))
private theorem fact1510 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3284 : Nonempty (sp13) := condition1493
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp13)))
private theorem fact1511 : ¬(Finite (sp2)) :=
  propLogic16 _ _ fact578 («conditional_rule.closed-extension-finite» (X := (sp13)))
private theorem fact1512 : Countable (sp2) :=
  propLogic6 _ _ fact580 («conditional_rule.closed-extension-countable» (X := (sp13)))
private theorem fact1513 : FirstCountableTopology (sp2) :=
  propLogic6 _ _ fact582 («conditional_rule.closed-extension-first-countable» (X := (sp13)))
private theorem fact1514 : SecondCountableTopology (sp2) :=
  propLogic6 _ _ fact584 («conditional_rule.closed-extension-second-countable» (X := (sp13)))
private theorem fact1515 : BaireSpace (sp2) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp13)))
private theorem fact1516 : T0Space (sp2) :=
  propLogic6 _ _ fact588 («conditional_rule.closed-extension-t0» (X := (sp13)))
private theorem fact1517 : TopologyByExample.TDSpace (sp17) :=
  propLogic6 _ _ fact589 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1518 : Nonempty (sp40) := by
  have h3302 : Nonempty TopologyByExample.KhalimskyLine := condition434
  let : Nonempty TopologyByExample.KhalimskyLine := h3302
  have h3301 : Nonempty (sp40) := inferInstance
  exact h3301
private theorem fact1519 : ¬(T1Space (sp17)) :=
  have _h3303 : Nonempty (sp40) := condition1518
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1520 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3306 : Nonempty (sp40) := condition1518
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1521 : ¬(T2Space (sp17)) :=
  have _h3309 : Nonempty (sp40) := condition1518
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1522 : ¬(TopologyByExample.DSpace (sp17)) :=
  propLogic16 _ _ fact552 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1523 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic16 _ _ fact554 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1524 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic16 _ _ fact556 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1525 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic15 _ _ fact593 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1526 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic25 _ _ _ fact559 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1527 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic16 _ _ fact561 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1528 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic16 _ _ fact563 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1529 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic6 _ _ fact565 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1530 : ¬(CompactSpace (sp17)) :=
  propLogic16 _ _ fact567 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1531 : LocallyCompactSpace (sp17) :=
  propLogic6 _ _ fact569 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1532 : PrespectralSpace (sp17) :=
  propLogic6 _ _ fact571 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1533 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic6 _ _ fact573 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1534 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic16 _ _ fact575 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1535 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3338 : Nonempty (sp40) := condition1518
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1536 : ¬(Finite (sp17)) :=
  propLogic16 _ _ fact595 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1537 : Countable (sp17) :=
  propLogic6 _ _ fact579 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1538 : FirstCountableTopology (sp17) :=
  propLogic6 _ _ fact581 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1539 : SecondCountableTopology (sp17) :=
  propLogic6 _ _ fact583 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1540 : BaireSpace (sp17) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1541 : T0Space (sp17) :=
  propLogic6 _ _ fact587 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1542 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic16 _ _ fact596 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1543 : ¬(T1Space (sp14)) :=
  have _h3355 : Nonempty (sp38) := condition675
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1544 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3358 : Nonempty (sp38) := condition675
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1545 : ¬(T2Space (sp14)) :=
  have _h3361 : Nonempty (sp38) := condition675
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1546 : TopologyByExample.DSpace (sp14) :=
  propLogic6 _ _ fact600 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1547 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic16 _ _ fact601 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1548 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic16 _ _ fact602 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1549 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ fact603 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1550 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic25 _ _ _ fact604 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1551 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic16 _ _ fact605 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1552 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic16 _ _ fact606 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1553 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic6 _ _ fact607 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1554 : ¬(CompactSpace (sp14)) :=
  propLogic16 _ _ fact608 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1555 : LocallyCompactSpace (sp14) :=
  propLogic6 _ _ fact609 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1556 : PrespectralSpace (sp14) :=
  propLogic6 _ _ fact610 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1557 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic6 _ _ fact611 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1558 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic16 _ _ fact612 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1559 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3390 : Nonempty (sp38) := condition675
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1560 : ¬(Finite (sp14)) :=
  propLogic16 _ _ fact614 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1561 : Countable (sp14) :=
  propLogic6 _ _ fact615 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1562 : FirstCountableTopology (sp14) :=
  propLogic6 _ _ fact616 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1563 : SecondCountableTopology (sp14) :=
  propLogic6 _ _ fact617 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1564 : BaireSpace (sp14) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1565 : T0Space (sp14) :=
  propLogic6 _ _ fact619 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1566 : TopologyByExample.TDSpace (sp41) :=
  propLogic6 _ _ fact620 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1567 : ¬(T1Space (sp41)) :=
  have _h3407 : Nonempty (sp67) := condition700
  propLogic23 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1568 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3410 : Nonempty (sp67) := condition700
  propLogic23 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1569 : ¬(T2Space (sp41)) :=
  have _h3413 : Nonempty (sp67) := condition700
  propLogic23 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1570 : TopologyByExample.DSpace (sp41) :=
  propLogic6 _ _ fact624 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1571 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic16 _ _ fact625 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1572 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic16 _ _ fact626 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1573 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic15 _ _ fact627 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1574 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic25 _ _ _ fact628 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1575 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic16 _ _ fact629 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1576 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic16 _ _ fact630 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1577 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic6 _ _ fact631 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1578 : ¬(CompactSpace (sp41)) :=
  propLogic16 _ _ fact632 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1579 : LocallyCompactSpace (sp41) :=
  propLogic6 _ _ fact633 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1580 : PrespectralSpace (sp41) :=
  propLogic6 _ _ fact634 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1581 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic6 _ _ fact635 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1582 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic16 _ _ fact636 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1583 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3442 : Nonempty (sp67) := condition700
  propLogic23 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1584 : ¬(Finite (sp41)) :=
  propLogic16 _ _ fact638 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1585 : Countable (sp41) :=
  propLogic6 _ _ fact639 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1586 : FirstCountableTopology (sp41) :=
  propLogic6 _ _ fact640 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1587 : SecondCountableTopology (sp41) :=
  propLogic6 _ _ fact641 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1588 : BaireSpace (sp41) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1589 : T0Space (sp41) :=
  propLogic6 _ _ fact643 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1590 : TopologyByExample.DSpace (sp55) :=
  propLogic20 _ _ _ Shared03.fact656 Shared03.fact888 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1591 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic20 _ _ _ Shared03.fact658 Shared03.fact917 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1592 : TopologyByExample.SoberSpace (sp55) :=
  propLogic20 _ _ _ Shared03.fact657 Shared03.fact903 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1593 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic20 _ _ _ Shared03.fact1213 Shared03.fact1165 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1594 : BaireSpace (sp55) :=
  propLogic20 _ _ _ Shared00.fact323 Shared03.fact882 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1595 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic72 _ _ fact674 («conditional_rule.closed-extension-t-d» (X := (sp16)))
private theorem fact1596 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact1595 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1597 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic72 _ _ fact680 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1598 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic3 _ _ fact1597 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1599 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp16)))
private theorem fact1600 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp16)) :=
  have _h3479 : Nonempty (sp38) := condition675
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1601 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic22 _ _ fact1600 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp16)))
private theorem fact1602 : ¬(T2Space (sp3)) :=
  propLogic33 _ _ _ fact1599 fact1601 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1603 : TopologyByExample.DSpace (sp3) :=
  propLogic40 _ _ fact679 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1604 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic72 _ _ fact681 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1605 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic22 _ _ fact682 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1606 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic100 _ _ _ fact683 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1607 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic72 _ _ fact684 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1608 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic72 _ _ fact685 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1609 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic40 _ _ fact686 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1610 : CompactSpace (sp3) :=
  propLogic40 _ _ fact687 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1611 : LocallyCompactSpace (sp3) :=
  propLogic40 _ _ fact688 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1612 : PrespectralSpace (sp3) :=
  propLogic40 _ _ fact689 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1613 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic40 _ _ fact690 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1614 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic72 _ _ fact691 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1615 : PreconnectedSpace (sp3) :=
  propLogic5 _ _ fact1599 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1616 : ¬(IndiscreteTopology (sp3)) :=
  propLogic3 _ _ fact1614 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1617 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic26 _ _ _ fact1615 fact1616 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1618 : ¬(Finite (sp3)) :=
  propLogic72 _ _ fact693 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1619 : Countable (sp3) :=
  propLogic40 _ _ fact694 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1620 : FirstCountableTopology (sp3) :=
  propLogic40 _ _ fact695 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1621 : SecondCountableTopology (sp3) :=
  propLogic40 _ _ fact696 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1622 : BaireSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1623 : T0Space (sp3) :=
  propLogic40 _ _ fact698 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1624 : TopologyByExample.TDSpace (sp20) :=
  propLogic40 _ _ fact699 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1625 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1626 : PreconnectedSpace (sp20) :=
  propLogic5 _ _ fact1625 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp20)))
private theorem fact1627 : TopologyByExample.HasIsolatedPoint (sp20) :=
  propLogic17 _ («conditional_rule.closed-extension-isolated-point» (X := (sp44)))
private theorem fact1628 : PreconnectedSpace (sp44) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (sp67)))
private theorem fact1629 : ¬(TotallyDisconnectedSpace (sp67)) :=
  propLogic14 _ _ _ Shared02.fact269 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1630 : ¬(TopologyByExample.HasDispersionPoint (sp44)) :=
  propLogic120 _ _ fact1629 («conditional_rule.open-extension-dispersion-point» (X := (sp67)))
private theorem fact1631 : ¬(CompletelyNormalSpace (sp67)) :=
  propLogic14 _ _ _ Shared02.fact254 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1632 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic16 _ _ fact1631 («conditional_rule.open-extension-completely-normal» (X := (sp67)))
private theorem fact1633 : ¬(TopologyByExample.BiconnectedSpace (sp44)) :=
  propLogic122 _ _ _ _ fact701 fact1630 fact1632 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp44)) (h1 := h1) (h3 := h3))
private theorem fact1634 : ¬(TopologyByExample.BiconnectedSpace (sp20)) :=
  propLogic123 _ _ _ fact1628 fact1633 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp44)))
private theorem fact1635 : ¬(Subsingleton (sp20)) :=
  propLogic1 _ _ fact1634 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp20)))
private theorem fact1636 : ¬(T1Space (sp20)) :=
  propLogic62 _ _ _ _ fact1626 fact1627 fact1635 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp20)))
private theorem fact1637 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic72 _ _ fact705 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1638 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic3 _ _ fact1637 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp20)))
private theorem fact1639 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3558 : Nonempty (sp67) := condition700
  propLogic23 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp67)))
private theorem fact1640 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic22 _ _ fact1639 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1641 : ¬(T2Space (sp20)) :=
  propLogic33 _ _ _ fact1625 fact1640 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact1642 : TopologyByExample.DSpace (sp20) :=
  propLogic40 _ _ fact704 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1643 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic72 _ _ fact706 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1644 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic22 _ _ fact707 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1645 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic100 _ _ _ fact708 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1646 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic72 _ _ fact709 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1647 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic72 _ _ fact710 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1648 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic40 _ _ fact711 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1649 : CompactSpace (sp20) :=
  propLogic40 _ _ fact712 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1650 : LocallyCompactSpace (sp20) :=
  propLogic40 _ _ fact713 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1651 : PrespectralSpace (sp20) :=
  propLogic40 _ _ fact714 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1652 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic40 _ _ fact715 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1653 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic72 _ _ fact716 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1654 : ¬(IndiscreteTopology (sp20)) :=
  propLogic3 _ _ fact1653 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp20)))
private theorem fact1655 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic26 _ _ _ fact1626 fact1654 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp20)))
private theorem fact1656 : ¬(Finite (sp20)) :=
  propLogic72 _ _ fact718 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1657 : Countable (sp20) :=
  propLogic40 _ _ fact719 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1658 : FirstCountableTopology (sp20) :=
  propLogic40 _ _ fact720 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1659 : SecondCountableTopology (sp20) :=
  propLogic40 _ _ fact721 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1660 : BaireSpace (sp20) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1661 : T0Space (sp20) :=
  propLogic40 _ _ fact723 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1662 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic16 _ _ Shared03.fact1191 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1663 : Nonempty (sp55) := by
  have h3606 : Nonempty TopologyByExample.NatTopScottSpace := condition725
  let : Nonempty TopologyByExample.NatTopScottSpace := h3606
  have h3605 : Nonempty (sp55) := inferInstance
  exact h3605
private theorem fact1664 : ¬(T1Space (sp27)) :=
  have _h3607 : Nonempty (sp55) := condition1663
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1665 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3610 : Nonempty (sp55) := condition1663
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1666 : ¬(T2Space (sp27)) :=
  have _h3613 : Nonempty (sp55) := condition1663
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1667 : TopologyByExample.DSpace (sp27) :=
  propLogic6 _ _ fact1590 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1668 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic6 _ _ fact1591 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1669 : TopologyByExample.SoberSpace (sp27) :=
  propLogic6 _ _ fact1592 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1670 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic16 _ _ Shared03.fact1175 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1671 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic6 _ _ fact1593 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1672 : TopologyByExample.BSpace (sp27) :=
  propLogic6 _ _ Shared03.fact1176 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1673 : TopologyByExample.CSpace (sp27) :=
  propLogic6 _ _ Shared03.fact1177 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1674 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic6 _ _ Shared03.fact1183 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1675 : CompactSpace (sp27) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1676 : LocallyCompactSpace (sp27) :=
  propLogic6 _ _ Shared03.fact1188 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1677 : PrespectralSpace (sp27) :=
  propLogic6 _ _ Shared03.fact1182 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1678 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic6 _ _ Shared03.fact1180 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1679 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic16 _ _ Shared03.fact1189 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1680 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3642 : Nonempty (sp55) := condition1663
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1681 : ¬(Finite (sp27)) :=
  propLogic16 _ _ Shared03.fact1185 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1682 : Countable (sp27) :=
  propLogic6 _ _ Shared03.fact1184 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1683 : FirstCountableTopology (sp27) :=
  propLogic6 _ _ Shared03.fact1186 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1684 : SecondCountableTopology (sp27) :=
  propLogic6 _ _ Shared03.fact1190 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1685 : BaireSpace (sp27) :=
  propLogic6 _ _ fact1594 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1686 : T0Space (sp27) :=
  propLogic6 _ _ Shared03.fact1192 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1687 : TopologyByExample.TDSpace (sp62) :=
  propLogic6 _ _ Shared03.fact905 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1688 : ¬(T1Space (sp62)) :=
  have _h3659 : Nonempty TopologyByExample.KhalimskyLine := condition434
  propLogic23 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1689 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3662 : Nonempty TopologyByExample.KhalimskyLine := condition434
  propLogic23 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1690 : ¬(T2Space (sp62)) :=
  have _h3665 : Nonempty TopologyByExample.KhalimskyLine := condition434
  propLogic23 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1691 : TopologyByExample.DSpace (sp62) :=
  propLogic6 _ _ Shared03.fact888 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1692 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic6 _ _ Shared03.fact917 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1693 : TopologyByExample.SoberSpace (sp62) :=
  propLogic6 _ _ Shared03.fact903 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1694 : AlexandrovDiscrete (sp62) :=
  propLogic6 _ _ Shared03.fact111 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1695 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic6 _ _ Shared03.fact1165 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1696 : TopologyByExample.BSpace (sp62) :=
  propLogic6 _ _ Shared03.fact880 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1697 : TopologyByExample.CSpace (sp62) :=
  propLogic6 _ _ Shared03.fact884 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1698 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic6 _ _ Shared03.fact113 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1699 : CompactSpace (sp62) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1700 : LocallyCompactSpace (sp62) :=
  propLogic6 _ _ Shared03.fact112 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1701 : PrespectralSpace (sp62) :=
  propLogic6 _ _ Shared03.fact886 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1702 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic6 _ _ Shared03.fact1179 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1703 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic16 _ _ Shared03.fact159 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1704 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3694 : Nonempty TopologyByExample.KhalimskyLine := condition434
  propLogic23 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1705 : ¬(Finite (sp62)) :=
  propLogic16 _ _ Shared03.fact890 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1706 : Countable (sp62) :=
  propLogic6 _ _ Shared03.fact129 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1707 : FirstCountableTopology (sp62) :=
  propLogic6 _ _ Shared03.fact892 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1708 : SecondCountableTopology (sp62) :=
  propLogic6 _ _ Shared03.fact901 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1709 : BaireSpace (sp62) :=
  propLogic6 _ _ Shared03.fact882 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1710 : T0Space (sp62) :=
  propLogic6 _ _ Shared03.fact183 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
-- 10001100000000000000000: sum(line-two-origins, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact5, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (49 : Nat).testBit i.val) :=
  Core.mk_realises 49 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact5) (dec_false fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (49 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact23, realises6⟩
-- 10000000000101000000000: sum(long-circle, product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.fact1093, Shared01.fact1099, fact27, fact29, Shared01.fact1087, fact31, fact33, fact36, fact38, fact49, fact51, Shared01.fact1085, fact53, fact57, fact58, fact60, fact65, fact66, fact69, fact74, fact79, fact82, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared01.fact1093) (dec_false Shared01.fact1099) (dec_false fact27) (dec_false fact29) (dec_false Shared01.fact1087) (dec_false fact31) (dec_false fact33) (dec_false fact36) (dec_false fact38) (dec_false fact49) (dec_false fact51) (dec_true Shared01.fact1085) (dec_false fact53) (dec_true fact57) (dec_false fact58) (dec_false fact60) (dec_false fact65) (dec_false fact66) (dec_false fact69) (dec_false fact74) (dec_false fact79) (dec_false fact82) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.fact1097, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared01.fact309, Shared00.fact1150, fact87, fact89, Shared01.fact280, Shared01.fact318, Shared01.fact306, Shared01.fact233, Shared01.fact298, Shared01.fact236, Shared01.fact240, Shared01.fact263, Shared01.fact250, fact91, Shared01.fact254, Shared01.fact244, Shared01.fact294, fact93, Shared01.fact284, Shared01.fact270, Shared01.fact287, Shared01.fact301, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared01.fact309) (dec_false Shared00.fact1150) (dec_false fact87) (dec_false fact89) (dec_true Shared01.fact280) (dec_false Shared01.fact318) (dec_false Shared01.fact306) (dec_false Shared01.fact233) (dec_false Shared01.fact298) (dec_false Shared01.fact236) (dec_false Shared01.fact240) (dec_true Shared01.fact263) (dec_false Shared01.fact250) (dec_true fact91) (dec_false Shared01.fact254) (dec_false Shared01.fact244) (dec_false Shared01.fact294) (dec_false fact93) (dec_false Shared01.fact284) (dec_false Shared01.fact270) (dec_false Shared01.fact287) (dec_false Shared01.fact301) (dec_false fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared01.fact313, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact96, fact97, fact86, fact88, Shared03.fact929, Shared03.fact937, Shared03.fact935, Shared03.fact921, Shared03.fact933, Shared03.fact922, Shared03.fact923, Shared03.fact927, Shared03.fact925, fact90, Shared03.fact926, Shared03.fact924, Shared03.fact932, fact92, Shared03.fact930, Shared03.fact928, Shared03.fact931, Shared03.fact934, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact96) (dec_true fact97) (dec_false fact86) (dec_false fact88) (dec_true Shared03.fact929) (dec_false Shared03.fact937) (dec_false Shared03.fact935) (dec_false Shared03.fact921) (dec_false Shared03.fact933) (dec_false Shared03.fact922) (dec_false Shared03.fact923) (dec_true Shared03.fact927) (dec_false Shared03.fact925) (dec_true fact90) (dec_false Shared03.fact926) (dec_false Shared03.fact924) (dec_false Shared03.fact932) (dec_false fact92) (dec_false Shared03.fact930) (dec_false Shared03.fact928) (dec_false Shared03.fact931) (dec_false Shared03.fact934) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact936, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact101, fact102, fact104, fact105, fact107, fact109, fact111, fact112, fact113, fact114, fact115, fact116, fact117, fact118, fact119, fact121, fact122, fact127, fact128, fact130, fact131, fact132, fact137⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact101) (dec_true fact102) (dec_true fact104) (dec_true fact105) (dec_true fact107) (dec_true fact109) (dec_true fact111) (dec_false fact112) (dec_false fact113) (dec_false fact114) (dec_false fact115) (dec_false fact116) (dec_false fact117) (dec_false fact118) (dec_false fact119) (dec_true fact121) (dec_false fact122) (dec_false fact127) (dec_false fact128) (dec_true fact130) (dec_false fact131) (dec_false fact132) (dec_false fact137)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact139, realises179⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact163, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact164) (dec_true fact165) (dec_false fact166) (dec_false fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_false fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact187, realises231⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact211, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact235, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_true fact240) (dec_false fact241) (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact247) (dec_false fact248) (dec_true fact249) (dec_false fact250) (dec_true fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_true fact256) (dec_false fact257) (dec_false fact258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact259, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_false fact272) (dec_true fact273) (dec_false fact274) (dec_true fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_true fact280) (dec_false fact281) (dec_false fact282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact283, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact284, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact284) (dec_false fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_true fact297) (dec_true fact298) (dec_true fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_true fact306) (dec_false fact307) (dec_false fact308)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact309, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact310, fact312, fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact310) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_true fact322) (dec_true fact323) (dec_true fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_false fact333)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact334, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact940, Shared03.fact942, fact26, fact28, Shared03.fact939, fact30, fact32, fact335, fact336, fact337, fact338, Shared03.fact938, fact52, fact56, fact339, fact59, fact340, fact341, fact342, fact343, fact345, fact347, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared03.fact940) (dec_false Shared03.fact942) (dec_false fact26) (dec_false fact28) (dec_false Shared03.fact939) (dec_false fact30) (dec_false fact32) (dec_false fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_true Shared03.fact938) (dec_false fact52) (dec_true fact56) (dec_false fact339) (dec_false fact59) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_true fact345) (dec_true fact347) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact941, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_true fact369) (dec_false fact370)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact371, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact372, fact373, fact374, fact375, fact377, fact379, fact381, fact382, fact384, fact386, fact388, fact390, fact392, fact394, fact396, fact398, fact400, fact401, fact402, fact404, fact406, fact408, fact410⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact377) (dec_false fact379) (dec_false fact381) (dec_false fact382) (dec_false fact384) (dec_false fact386) (dec_false fact388) (dec_true fact390) (dec_false fact392) (dec_true fact394) (dec_true fact396) (dec_false fact398) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact404) (dec_true fact406) (dec_true fact408) (dec_false fact410)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact412, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact413, fact414, fact415, fact416, fact376, fact378, fact380, fact417, fact383, fact385, fact387, fact389, fact391, fact393, fact395, fact397, fact399, fact418, fact419, fact403, fact405, fact407, fact409⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact376) (dec_false fact378) (dec_false fact380) (dec_false fact417) (dec_false fact383) (dec_false fact385) (dec_false fact387) (dec_true fact389) (dec_false fact391) (dec_true fact393) (dec_true fact395) (dec_false fact397) (dec_false fact399) (dec_false fact418) (dec_false fact419) (dec_false fact403) (dec_true fact405) (dec_true fact407) (dec_false fact409)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact411, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact420, fact421, fact422, fact423, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact433, fact437, fact439, fact441, fact443, fact445, fact446, fact447, fact449, fact451, fact453, fact454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_false fact430) (dec_false fact431) (dec_true fact433) (dec_false fact437) (dec_true fact439) (dec_true fact441) (dec_false fact443) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact449) (dec_true fact451) (dec_true fact453) (dec_false fact454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact456, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact457) (dec_false fact458) (dec_false fact459) (dec_false fact460) (dec_true fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_true fact468) (dec_false fact469) (dec_true fact470) (dec_true fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact477) (dec_true fact478) (dec_false fact479)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact480, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_true fact501) (dec_true fact502) (dec_false fact503)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact504, realises372⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact505, fact507, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact505) (dec_false fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_false fact525) (dec_true fact526) (dec_true fact527) (dec_false fact528)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact529, realises381⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact100, fact99, fact103, fact98, fact106, fact108, fact110, fact533, fact534, fact538, fact537, fact539, fact542, fact536, fact543, fact120, fact544, fact126, fact546, fact129, fact540, fact547, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact100) (dec_true fact99) (dec_true fact103) (dec_true fact98) (dec_true fact106) (dec_true fact108) (dec_true fact110) (dec_false fact533) (dec_false fact534) (dec_false fact538) (dec_false fact537) (dec_false fact539) (dec_false fact542) (dec_false fact536) (dec_false fact543) (dec_true fact120) (dec_false fact544) (dec_false fact126) (dec_false fact546) (dec_true fact129) (dec_true fact540) (dec_true fact547) (dec_false fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact138, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact548, fact549, fact550, fact551, fact553, fact555, fact557, fact558, fact560, fact562, fact564, fact566, fact568, fact570, fact572, fact574, fact576, fact577, fact578, fact580, fact582, fact584, fact586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_false fact551) (dec_false fact553) (dec_false fact555) (dec_false fact557) (dec_false fact558) (dec_false fact560) (dec_false fact562) (dec_false fact564) (dec_true fact566) (dec_false fact568) (dec_true fact570) (dec_true fact572) (dec_true fact574) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact580) (dec_true fact582) (dec_true fact584) (dec_false fact586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact588, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact589, fact590, fact591, fact592, fact552, fact554, fact556, fact593, fact559, fact561, fact563, fact565, fact567, fact569, fact571, fact573, fact575, fact594, fact595, fact579, fact581, fact583, fact585⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact589) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact552) (dec_false fact554) (dec_false fact556) (dec_false fact593) (dec_false fact559) (dec_false fact561) (dec_false fact563) (dec_true fact565) (dec_false fact567) (dec_true fact569) (dec_true fact571) (dec_true fact573) (dec_false fact575) (dec_false fact594) (dec_false fact595) (dec_true fact579) (dec_true fact581) (dec_true fact583) (dec_false fact585)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact587, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_true fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_true fact607) (dec_false fact608) (dec_true fact609) (dec_true fact610) (dec_true fact611) (dec_false fact612) (dec_false fact613) (dec_false fact614) (dec_true fact615) (dec_true fact616) (dec_true fact617) (dec_false fact618)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact619, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact620) (dec_false fact621) (dec_false fact622) (dec_false fact623) (dec_true fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_true fact633) (dec_true fact634) (dec_true fact635) (dec_false fact636) (dec_false fact637) (dec_false fact638) (dec_true fact639) (dec_true fact640) (dec_true fact641) (dec_false fact642)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact643, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact654, fact656, fact657, fact658, fact659, fact660, fact662, fact663, fact664, fact665, fact667, fact668, fact669, fact670⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_true fact652) (dec_true fact654) (dec_true fact656) (dec_true fact657) (dec_false fact658) (dec_true fact659) (dec_true fact660) (dec_true fact662) (dec_false fact663) (dec_false fact664) (dec_false fact665) (dec_true fact667) (dec_true fact668) (dec_true fact669) (dec_false fact670)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact671, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact672, Shared03.fact1171, Shared03.fact1162, Shared03.fact1172, Shared03.fact1159, Shared03.fact1173, Shared03.fact1169, fact673, Shared03.fact1167, fact653, fact655, Shared03.fact1158, Shared03.fact1156, Shared03.fact1163, Shared03.fact1157, fact661, Shared03.fact1164, Shared03.fact1174, Shared03.fact1160, fact666, Shared03.fact1161, Shared03.fact1168, Shared03.fact1155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact672) (dec_false Shared03.fact1171) (dec_false Shared03.fact1162) (dec_false Shared03.fact1172) (dec_false Shared03.fact1159) (dec_false Shared03.fact1173) (dec_false Shared03.fact1169) (dec_true fact673) (dec_true Shared03.fact1167) (dec_true fact653) (dec_true fact655) (dec_true Shared03.fact1158) (dec_false Shared03.fact1156) (dec_true Shared03.fact1163) (dec_true Shared03.fact1157) (dec_true fact661) (dec_false Shared03.fact1164) (dec_false Shared03.fact1174) (dec_false Shared03.fact1160) (dec_true fact666) (dec_true Shared03.fact1161) (dec_true Shared03.fact1168) (dec_false Shared03.fact1155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1170, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact674, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact674) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_true fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_true fact687) (dec_true fact688) (dec_true fact689) (dec_true fact690) (dec_false fact691) (dec_false fact692) (dec_false fact693) (dec_true fact694) (dec_true fact695) (dec_true fact696) (dec_false fact697)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact698, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact699, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact699) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_true fact704) (dec_false fact705) (dec_false fact706) (dec_false fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_true fact712) (dec_true fact713) (dec_true fact714) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_false fact722)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact723, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact724, fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact724) (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_true fact734) (dec_true fact735) (dec_true fact736) (dec_true fact737) (dec_true fact738) (dec_true fact739) (dec_true fact740) (dec_true fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_true fact745) (dec_true fact746) (dec_true fact747) (dec_false fact748)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact749, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact750, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact750) (dec_false fact752) (dec_false fact753) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_true fact758) (dec_true fact759) (dec_true fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_false fact773)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact774, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact775, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact775) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_false fact798) (dec_true fact799)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact800, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared01.fact310, Shared01.fact315, Shared01.fact291, Shared01.fact316, Shared01.fact281, Shared01.fact319, Shared01.fact307, Shared01.fact234, Shared01.fact299, Shared01.fact237, Shared01.fact241, Shared01.fact264, Shared01.fact251, fact801, Shared01.fact255, Shared01.fact245, Shared01.fact295, Shared01.fact320, Shared01.fact285, Shared01.fact271, Shared01.fact288, Shared01.fact302, Shared01.fact238⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false Shared01.fact310) (dec_false Shared01.fact315) (dec_false Shared01.fact291) (dec_false Shared01.fact316) (dec_true Shared01.fact281) (dec_false Shared01.fact319) (dec_false Shared01.fact307) (dec_false Shared01.fact234) (dec_false Shared01.fact299) (dec_false Shared01.fact237) (dec_false Shared01.fact241) (dec_true Shared01.fact264) (dec_false Shared01.fact251) (dec_true fact801) (dec_false Shared01.fact255) (dec_false Shared01.fact245) (dec_false Shared01.fact295) (dec_false Shared01.fact320) (dec_false Shared01.fact285) (dec_false Shared01.fact271) (dec_false Shared01.fact288) (dec_false Shared01.fact302) (dec_true Shared01.fact238)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, Shared01.fact314, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_true fact807) (dec_true fact808) (dec_true fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_true fact814) (dec_false fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_false fact823) (dec_false fact824) (dec_true fact825)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact826, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact827, fact829, fact830, fact831, fact833, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact855⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact827) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_true fact833) (dec_true fact835) (dec_true fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_true fact843) (dec_true fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact855)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact856, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_true fact861) (dec_true fact862) (dec_true fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_true fact868) (dec_true fact869) (dec_true fact870) (dec_false fact871) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_true fact880)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact881, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared01.fact1090, Shared01.fact1089, fact40, fact882, fact832, fact834, fact54, fact35, fact37, fact48, fact50, Shared01.fact1083, fact842, fact55, fact47, fact872, fact64, fact46, fact68, fact73, fact78, fact81, fact854⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared01.fact1090) (dec_true Shared01.fact1089) (dec_true fact40) (dec_true fact882) (dec_true fact832) (dec_true fact834) (dec_true fact54) (dec_false fact35) (dec_false fact37) (dec_false fact48) (dec_false fact50) (dec_true Shared01.fact1083) (dec_true fact842) (dec_true fact55) (dec_false fact47) (dec_true fact872) (dec_false fact64) (dec_false fact46) (dec_false fact68) (dec_false fact73) (dec_false fact78) (dec_false fact81) (dec_true fact854)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared01.fact1095, realises629⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact883, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact883) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_false fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_true fact904) (dec_false fact905) (dec_true fact906)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact907, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact908) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_true fact912) (dec_true fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_true fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_true fact928) (dec_false fact929) (dec_true fact930)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact931, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact932, fact934, fact936, fact941, fact933, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact935, fact952, fact953, fact954, fact955, fact956, fact957, fact958⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact932) (dec_false fact934) (dec_false fact936) (dec_false fact941) (dec_false fact933) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_true fact949) (dec_true fact950) (dec_false fact951) (dec_false fact935) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_true fact956) (dec_false fact957) (dec_true fact958)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact959, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_true fact973) (dec_false fact974) (dec_true fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_true fact982)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact983, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact984, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact984) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_true fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005) (dec_false fact1006) (dec_true fact1007)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1008, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_true fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_true fact1031)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1032, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_false fact1036) (dec_true fact1037) (dec_true fact1038) (dec_true fact1039) (dec_false fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_false fact1045) (dec_true fact1046) (dec_false fact1047) (dec_true fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_true fact1055)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1056, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061) (dec_true fact1062) (dec_true fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_true fact1068) (dec_false fact1069) (dec_true fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_true fact1077) (dec_false fact1078) (dec_true fact1079)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1080, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact312, Shared03.fact295, Shared03.fact300, Shared03.fact294, Shared03.fact321, Shared03.fact329, Shared03.fact327, Shared03.fact299, Shared03.fact325, Shared03.fact306, Shared03.fact313, Shared03.fact317, Shared03.fact315, Shared03.fact316, Shared03.fact305, Shared03.fact314, Shared03.fact324, Shared03.fact304, Shared03.fact322, Shared03.fact320, Shared03.fact323, Shared03.fact326, Shared03.fact311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact312) (dec_true Shared03.fact295) (dec_true Shared03.fact300) (dec_true Shared03.fact294) (dec_true Shared03.fact321) (dec_true Shared03.fact329) (dec_true Shared03.fact327) (dec_false Shared03.fact299) (dec_false Shared03.fact325) (dec_false Shared03.fact306) (dec_false Shared03.fact313) (dec_true Shared03.fact317) (dec_false Shared03.fact315) (dec_true Shared03.fact316) (dec_false Shared03.fact305) (dec_true Shared03.fact314) (dec_false Shared03.fact324) (dec_false Shared03.fact304) (dec_false Shared03.fact322) (dec_false Shared03.fact320) (dec_true Shared03.fact323) (dec_false Shared03.fact326) (dec_true Shared03.fact311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact328, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_true fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_true fact1092) (dec_true fact1093) (dec_true fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_true fact1101) (dec_false fact1102) (dec_true fact1103)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1104, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_true fact1125) (dec_true fact1126) (dec_true fact1127)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1128, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_true fact1133) (dec_true fact1134) (dec_true fact1135) (dec_false fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_true fact1150) (dec_true fact1151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1152, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1153, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1153) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_true fact1177) (dec_true fact1178)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1179, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1180, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1180) (dec_false fact1184) (dec_false fact1185) (dec_false fact1186) (dec_true fact1187) (dec_true fact1188) (dec_true fact1189) (dec_false fact1190) (dec_false fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_true fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_false fact1201) (dec_false fact1202) (dec_true fact1203) (dec_true fact1204) (dec_true fact1205)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1206, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1207, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1207) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_true fact1219) (dec_false fact1220) (dec_true fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_true fact1228) (dec_true fact1229) (dec_true fact1230)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1231, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1232, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1232) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_true fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_false fact1245) (dec_true fact1246) (dec_false fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_true fact1254) (dec_true fact1255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1256, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_true fact1262) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_false fact1269) (dec_true fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1280, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_true fact1285) (dec_true fact1286) (dec_true fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_true fact1292) (dec_false fact1293) (dec_true fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_true fact1301) (dec_true fact1302) (dec_true fact1303)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1304, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared03.fact271, Shared03.fact270, Shared03.fact286, Shared03.fact290, Shared03.fact283, Shared03.fact291, Shared03.fact288, Shared03.fact267, Shared03.fact287, Shared03.fact266, Shared03.fact272, Shared03.fact280, Shared03.fact276, Shared03.fact279, Shared03.fact265, Shared03.fact273, Shared03.fact284, Shared03.fact292, Shared03.fact285, Shared03.fact282, fact344, fact346, Shared03.fact269⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared03.fact271) (dec_true Shared03.fact270) (dec_false Shared03.fact286) (dec_false Shared03.fact290) (dec_true Shared03.fact283) (dec_true Shared03.fact291) (dec_true Shared03.fact288) (dec_false Shared03.fact267) (dec_false Shared03.fact287) (dec_false Shared03.fact266) (dec_false Shared03.fact272) (dec_true Shared03.fact280) (dec_false Shared03.fact276) (dec_true Shared03.fact279) (dec_false Shared03.fact265) (dec_false Shared03.fact273) (dec_false Shared03.fact284) (dec_false Shared03.fact292) (dec_false Shared03.fact285) (dec_false Shared03.fact282) (dec_true fact344) (dec_true fact346) (dec_true Shared03.fact269)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact289, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1305, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1305) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_true fact1321) (dec_true fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1331, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1332, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1332) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_false fact1345) (dec_true fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_true fact1354) (dec_true fact1355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1356, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1357, fact1358, fact1359, fact1360, fact1361, fact1363, fact1365, fact1366, fact1368, fact1370, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1385⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_true fact1363) (dec_true fact1365) (dec_false fact1366) (dec_false fact1368) (dec_false fact1370) (dec_false fact1372) (dec_true fact1373) (dec_false fact1374) (dec_true fact1375) (dec_true fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_true fact1382) (dec_true fact1383) (dec_true fact1385)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1386, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1387, fact1388, fact1389, fact1390, fact424, fact1362, fact1364, fact1391, fact1367, fact1369, fact1371, fact432, fact436, fact438, fact440, fact442, fact444, fact1392, fact1393, fact448, fact450, fact452, fact1384⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_true fact424) (dec_true fact1362) (dec_true fact1364) (dec_false fact1391) (dec_false fact1367) (dec_false fact1369) (dec_false fact1371) (dec_true fact432) (dec_false fact436) (dec_true fact438) (dec_true fact440) (dec_false fact442) (dec_false fact444) (dec_false fact1392) (dec_false fact1393) (dec_false fact448) (dec_true fact450) (dec_true fact452) (dec_true fact1384)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact455, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1417, realises952⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1418) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_true fact1423) (dec_true fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_true fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1441, realises955⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1442, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1442) (dec_false fact1444) (dec_false fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_true fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_true fact1463) (dec_true fact1464) (dec_true fact1465)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1466, realises960⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1467, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1467) (dec_false fact1469) (dec_false fact1470) (dec_false fact1471) (dec_true fact1472) (dec_true fact1473) (dec_true fact1474) (dec_false fact1475) (dec_false fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_true fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_true fact1489) (dec_true fact1490)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1491, realises963⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1492, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1492) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_true fact1504) (dec_false fact1505) (dec_true fact1506) (dec_true fact1507) (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_true fact1512) (dec_true fact1513) (dec_true fact1514) (dec_true fact1515)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1516, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1517, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1517) (dec_false fact1519) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_true fact1529) (dec_false fact1530) (dec_true fact1531) (dec_true fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1541, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1542) (dec_false fact1543) (dec_false fact1544) (dec_false fact1545) (dec_true fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_true fact1553) (dec_false fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1565, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_true fact1577) (dec_false fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581) (dec_false fact1582) (dec_false fact1583) (dec_false fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587) (dec_true fact1588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1589, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared03.fact1191, Shared03.fact1193, Shared03.fact1187, Shared03.fact1194, fact1590, fact1591, fact1592, Shared03.fact1175, fact1593, Shared03.fact1176, Shared03.fact1177, Shared03.fact1183, Shared03.fact1181, Shared03.fact1188, Shared03.fact1182, Shared03.fact1180, Shared03.fact1189, Shared03.fact1195, Shared03.fact1185, Shared03.fact1184, Shared03.fact1186, Shared03.fact1190, fact1594⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared03.fact1191) (dec_false Shared03.fact1193) (dec_false Shared03.fact1187) (dec_false Shared03.fact1194) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592) (dec_false Shared03.fact1175) (dec_true fact1593) (dec_true Shared03.fact1176) (dec_true Shared03.fact1177) (dec_true Shared03.fact1183) (dec_false Shared03.fact1181) (dec_true Shared03.fact1188) (dec_true Shared03.fact1182) (dec_true Shared03.fact1180) (dec_false Shared03.fact1189) (dec_false Shared03.fact1195) (dec_false Shared03.fact1185) (dec_true Shared03.fact1184) (dec_true Shared03.fact1186) (dec_true Shared03.fact1190) (dec_true fact1594)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared03.fact1192, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact905, Shared03.fact910, Shared03.fact898, Shared03.fact915, Shared03.fact888, Shared03.fact917, Shared03.fact903, Shared03.fact111, Shared03.fact1165, Shared03.fact880, Shared03.fact884, Shared03.fact113, Shared03.fact102, Shared03.fact112, Shared03.fact886, Shared03.fact1179, Shared03.fact159, Shared03.fact897, Shared03.fact890, Shared03.fact129, Shared03.fact892, Shared03.fact901, Shared03.fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact905) (dec_false Shared03.fact910) (dec_false Shared03.fact898) (dec_false Shared03.fact915) (dec_true Shared03.fact888) (dec_true Shared03.fact917) (dec_true Shared03.fact903) (dec_true Shared03.fact111) (dec_true Shared03.fact1165) (dec_true Shared03.fact880) (dec_true Shared03.fact884) (dec_true Shared03.fact113) (dec_false Shared03.fact102) (dec_true Shared03.fact112) (dec_true Shared03.fact886) (dec_true Shared03.fact1179) (dec_false Shared03.fact159) (dec_false Shared03.fact897) (dec_false Shared03.fact890) (dec_true Shared03.fact129) (dec_true Shared03.fact892) (dec_true Shared03.fact901) (dec_true Shared03.fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact183, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1595, fact1596, fact1598, fact1602, fact1603, fact1597, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1617, fact1618, fact1619, fact1620, fact1621, fact1622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1595) (dec_false fact1596) (dec_false fact1598) (dec_false fact1602) (dec_true fact1603) (dec_false fact1597) (dec_false fact1604) (dec_false fact1605) (dec_false fact1606) (dec_false fact1607) (dec_false fact1608) (dec_true fact1609) (dec_true fact1610) (dec_true fact1611) (dec_true fact1612) (dec_true fact1613) (dec_false fact1614) (dec_false fact1617) (dec_false fact1618) (dec_true fact1619) (dec_true fact1620) (dec_true fact1621) (dec_true fact1622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1623, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1624, fact1636, fact1638, fact1641, fact1642, fact1637, fact1643, fact1644, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1624) (dec_false fact1636) (dec_false fact1638) (dec_false fact1641) (dec_true fact1642) (dec_false fact1637) (dec_false fact1643) (dec_false fact1644) (dec_false fact1645) (dec_false fact1646) (dec_false fact1647) (dec_true fact1648) (dec_true fact1649) (dec_true fact1650) (dec_true fact1651) (dec_true fact1652) (dec_false fact1653) (dec_false fact1655) (dec_false fact1656) (dec_true fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1661, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1662, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1662) (dec_false fact1664) (dec_false fact1665) (dec_false fact1666) (dec_true fact1667) (dec_true fact1668) (dec_true fact1669) (dec_false fact1670) (dec_true fact1671) (dec_true fact1672) (dec_true fact1673) (dec_true fact1674) (dec_true fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_false fact1679) (dec_false fact1680) (dec_false fact1681) (dec_true fact1682) (dec_true fact1683) (dec_true fact1684) (dec_true fact1685)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1686, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1687) (dec_false fact1688) (dec_false fact1689) (dec_false fact1690) (dec_true fact1691) (dec_true fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696) (dec_true fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_false fact1703) (dec_false fact1704) (dec_false fact1705) (dec_true fact1706) (dec_true fact1707) (dec_true fact1708) (dec_true fact1709)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1710, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
