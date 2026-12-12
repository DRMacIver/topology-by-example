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
private noncomputable abbrev sp4 := TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))
private noncomputable abbrev sp5 := TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp7 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp8 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp11 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := (TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp14 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp15 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp16 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp21 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp23 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp24 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp25 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp27 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp30 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))
private noncomputable abbrev sp32 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp33 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp34 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp35 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp36 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp37 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp38 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp39 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp41 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp42 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp43 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp44 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp45 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp46 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp47 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp48 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp49 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp50 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp51 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp52 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp53 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp54 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp55 := (TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp56 := TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp57 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp58 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp59 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)
private noncomputable abbrev sp60 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp61 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp63 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp64 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp65 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp66 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp68 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp71 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp13) :=
  propLogic70 _ _ _ Shared02.fact1132 Shared01.fact469 («conditional_rule.sum-t-d» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp13)) :=
  propLogic25 _ _ _ Shared01.fact448 («conditional_rule.sum-t1» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp13)) :=
  propLogic13 _ _ _ Shared01.fact308 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp13)) :=
  propLogic13 _ _ _ Shared01.fact312 («conditional_rule.sum-t2» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp13) :=
  propLogic70 _ _ _ Shared03.fact1158 Shared01.fact439 («conditional_rule.sum-d-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic70 _ _ _ Shared01.fact313 Shared01.fact472 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic25 _ _ _ Shared01.fact468 («conditional_rule.sum-sober» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic13 _ _ _ Shared01.fact289 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic13 _ _ _ Shared01.fact309 («conditional_rule.sum-scott» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic13 _ _ _ Shared01.fact288 («conditional_rule.sum-b-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic13 _ _ _ Shared01.fact294 («conditional_rule.sum-c-space» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic25 _ _ _ Shared01.fact436 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(CompactSpace (sp13)) :=
  propLogic13 _ _ _ Shared01.fact298 («conditional_rule.sum-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic25 _ _ _ Shared01.fact451 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(PrespectralSpace (sp13)) :=
  propLogic13 _ _ _ Shared01.fact287 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic13 _ _ _ Shared01.fact295 («conditional_rule.sum-coherent» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic13 _ _ _ Shared01.fact306 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp13)) :=
  propLogic13 _ _ _ Shared01.fact314 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(Finite (sp13)) :=
  propLogic13 _ _ _ Shared01.fact307 («conditional_rule.sum-finite» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Countable (sp13)) :=
  propLogic13 _ _ _ Shared01.fact304 («conditional_rule.sum-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(FirstCountableTopology (sp13)) :=
  propLogic25 _ _ _ Shared01.fact445 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(SecondCountableTopology (sp13)) :=
  propLogic25 _ _ _ Shared01.fact467 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(BaireSpace (sp13)) :=
  propLogic25 _ _ _ Shared01.fact420 («conditional_rule.sum-baire» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : T0Space (sp13) :=
  propLogic70 _ _ _ Shared03.fact1162 Shared01.fact470 («conditional_rule.sum-t0» (X := (sp71)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty (sp71) := by
  have h52 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h52
  have h53 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h52
    exact (inferInstance))
  let : Nonempty Bool := h53
  have h51 : Nonempty (sp71) := (by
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
private theorem fact26 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h54 : Nonempty (sp71) := condition24
  have _h56 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic57 _ _ _ Shared01.fact308 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic14 _ _ _ fact26 («conditional_rule.sum-kc-space» (X := (sp70)) (Y := (sp53)))
private theorem fact28 : ¬(T2Space (sp53)) :=
  have _h61 : Nonempty (sp71) := condition24
  have _h62 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared01.fact312 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact29 : ¬(T2Space (sp24)) :=
  propLogic14 _ _ _ fact28 («conditional_rule.sum-t2» (X := (sp70)) (Y := (sp53)))
private theorem fact30 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  have _h67 : Nonempty (sp71) := condition24
  have _h68 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic61 _ _ _ _ _ Shared03.fact182 («conditional_rule.product-well-filtered-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic14 _ _ _ fact30 («conditional_rule.sum-well-filtered» (X := (sp70)) (Y := (sp53)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  have _h73 : Nonempty (sp71) := condition24
  have _h74 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic25 _ _ _ Shared03.fact183 («conditional_rule.product-sober» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact33 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic14 _ _ _ fact32 («conditional_rule.sum-sober» (X := (sp70)) (Y := (sp53)))
private theorem fact34 : ¬(LocallyPathConnectedSpace (sp70)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact35 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic3 _ _ fact34 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp70)))
private theorem fact36 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic20 _ _ _ fact35 («conditional_rule.sum-alexandrov» (X := (sp70)) (Y := (sp53)))
private theorem fact37 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic7 _ _ _ Shared02.fact404 fact35 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp70)))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic20 _ _ _ fact37 («conditional_rule.sum-scott» (X := (sp70)) (Y := (sp53)))
private theorem fact39 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact40 : TopologyByExample.KCSpace (sp70) :=
  propLogic107 _ _ _ _ _ _ _ _ _ _ Shared02.fact395 fact39 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact42 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic5 _ _ fact41 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact44 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact43 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact45 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ fact42 fact44 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic21 _ _ fact45 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact47 : ¬(PrespectralSpace (sp70)) :=
  propLogic0 _ _ _ fact40 fact46 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp70)))
private theorem fact48 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic3 _ _ fact47 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp70)))
private theorem fact49 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic20 _ _ _ fact48 («conditional_rule.sum-b-space» (X := (sp70)) (Y := (sp53)))
private theorem fact50 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic7 _ _ _ Shared02.fact404 fact35 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp70)))
private theorem fact51 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic20 _ _ _ fact50 («conditional_rule.sum-c-space» (X := (sp70)) (Y := (sp53)))
private theorem fact52 : ¬(CompactSpace (sp53)) :=
  have _h107 : Nonempty (sp71) := condition24
  have _h108 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared01.fact298 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact53 : ¬(CompactSpace (sp24)) :=
  propLogic14 _ _ _ fact52 («conditional_rule.sum-compact» (X := (sp70)) (Y := (sp53)))
private theorem fact54 : TopologyByExample.SoberSpace (sp70) :=
  propLogic48 _ _ _ _ _ _ _ _ _ _ Shared02.fact395 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : LocallyCompactSpace (sp70) :=
  propLogic33 _ _ _ fact54 Shared02.fact401 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp70)))
private theorem fact56 : LocallyCompactSpace (sp53) :=
  propLogic9 _ _ _ Shared03.fact1152 Shared03.fact172 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact57 : LocallyCompactSpace (sp24) :=
  propLogic18 _ _ _ fact55 fact56 («conditional_rule.sum-locally-compact» (X := (sp70)) (Y := (sp53)))
private theorem fact58 : ¬(PrespectralSpace (sp24)) :=
  propLogic20 _ _ _ fact47 («conditional_rule.sum-compact-open-basis» (X := (sp70)) (Y := (sp53)))
private theorem fact59 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h123 : Nonempty (sp71) := condition24
  have _h124 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic54 _ _ _ _ _ Shared01.fact295 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact60 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic14 _ _ _ fact59 («conditional_rule.sum-coherent» (X := (sp70)) (Y := (sp53)))
private theorem fact61 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact62 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact63 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic21 _ _ fact63 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact65 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic20 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (sp70)) (Y := (sp53)))
private theorem fact66 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic20 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := (sp70)) (Y := (sp53)))
private theorem fact67 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact62 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(Finite (sp70)) :=
  propLogic51 _ _ fact67 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact69 : ¬(Finite (sp24)) :=
  propLogic20 _ _ _ fact68 («conditional_rule.sum-finite» (X := (sp70)) (Y := (sp53)))
private theorem fact70 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact71 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact70 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact72 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact73 : ¬(Countable (sp70)) :=
  propLogic51 _ _ fact72 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact74 : ¬(Countable (sp24)) :=
  propLogic20 _ _ _ fact73 («conditional_rule.sum-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact75 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact76 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact77 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic42 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact78 : ¬(FirstCountableTopology (sp70)) :=
  propLogic122 _ _ _ Shared02.fact402 fact77 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact79 : ¬(FirstCountableTopology (sp24)) :=
  propLogic20 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact80 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact71 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(SecondCountableTopology (sp70)) :=
  propLogic21 _ _ fact80 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(SecondCountableTopology (sp24)) :=
  propLogic20 _ _ _ fact81 («conditional_rule.sum-second-countable» (X := (sp70)) (Y := (sp53)))
private theorem fact83 : ¬(BaireSpace (sp53)) :=
  have _h165 : Nonempty (sp71) := condition24
  have _h166 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic62 _ _ _ _ _ _ _ Shared03.fact166 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact84 : ¬(BaireSpace (sp24)) :=
  propLogic14 _ _ _ fact83 («conditional_rule.sum-baire» (X := (sp70)) (Y := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h172 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h172
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h171 : Nonempty (sp71) := condition24
  have _h173 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic66 _ _ _ Shared03.fact433 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic28 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact88 : ¬(T2Space (sp45)) :=
  have _h178 : Nonempty (sp71) := condition24
  have _h179 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic14 _ _ _ Shared03.fact444 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(T2Space (sp21)) :=
  propLogic28 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact90 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  have _h184 : Nonempty (sp71) := condition24
  have _h185 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic67 _ _ _ _ _ Shared03.fact278 («conditional_rule.product-well-filtered-transfers» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic28 _ _ _ fact90 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact92 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  have _h190 : Nonempty (sp71) := condition24
  have _h191 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic14 _ _ _ Shared03.fact279 («conditional_rule.product-sober» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic28 _ _ _ fact92 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact94 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h196 : Nonempty (sp71) := condition24
  have _h197 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic14 _ _ _ Shared03.fact247 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic28 _ _ _ fact94 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact96 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h202 : Nonempty (sp71) := condition24
  have _h203 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic67 _ _ _ _ _ Shared03.fact274 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic28 _ _ _ fact96 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact98 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h208 : Nonempty (sp71) := condition24
  have _h209 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic14 _ _ _ Shared03.fact250 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact99 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic28 _ _ _ fact98 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact100 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h214 : Nonempty (sp71) := condition24
  have _h215 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic14 _ _ _ Shared03.fact249 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact101 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic28 _ _ _ fact100 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact102 : ¬(CompactSpace (sp45)) :=
  have _h220 : Nonempty (sp71) := condition24
  have _h221 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic20 _ _ _ Shared01.fact298 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact103 : ¬(CompactSpace (sp21)) :=
  propLogic28 _ _ _ fact102 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact104 : LocallyCompactSpace (sp45) :=
  propLogic10 _ _ _ Shared03.fact1152 Shared03.fact260 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact105 : LocallyCompactSpace (sp21) :=
  propLogic30 _ _ _ Shared03.fact516 fact104 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact106 : ¬(PrespectralSpace (sp45)) :=
  have _h230 : Nonempty (sp71) := condition24
  have _h231 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic20 _ _ _ Shared01.fact287 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact107 : ¬(PrespectralSpace (sp21)) :=
  propLogic28 _ _ _ fact106 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact108 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h236 : Nonempty (sp71) := condition24
  have _h237 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic65 _ _ _ _ _ Shared01.fact295 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact109 : ¬(TopologyByExample.CoherentSpace (sp21)) :=
  propLogic28 _ _ _ fact108 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact110 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h242 : Nonempty (sp71) := condition24
  have _h243 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic20 _ _ _ Shared01.fact306 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic28 _ _ _ fact110 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact112 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h248 : Nonempty (sp71) := condition24
  have _h249 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic14 _ _ _ Shared03.fact448 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic28 _ _ _ fact112 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact114 : ¬(Finite (sp45)) :=
  have _h254 : Nonempty (sp71) := condition24
  have _h255 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic14 _ _ _ Shared03.fact268 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : ¬(Finite (sp21)) :=
  propLogic28 _ _ _ fact114 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact116 : ¬(Countable (sp45)) :=
  have _h260 : Nonempty (sp71) := condition24
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic20 _ _ _ Shared01.fact304 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(Countable (sp21)) :=
  propLogic28 _ _ _ fact116 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact118 : ¬(FirstCountableTopology (sp45)) :=
  have _h266 : Nonempty (sp71) := condition24
  propLogic21 _ _ Shared03.fact246 («conditional_rule.product-first-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(FirstCountableTopology (sp21)) :=
  propLogic28 _ _ _ fact118 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact120 : ¬(SecondCountableTopology (sp45)) :=
  have _h271 : Nonempty (sp71) := condition24
  propLogic21 _ _ Shared03.fact276 («conditional_rule.product-second-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(SecondCountableTopology (sp21)) :=
  propLogic28 _ _ _ fact120 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact122 : ¬(BaireSpace (sp45)) :=
  have _h276 : Nonempty (sp71) := condition24
  have _h277 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic64 _ _ _ _ _ _ _ Shared03.fact252 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(BaireSpace (sp21)) :=
  propLogic28 _ _ _ fact122 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp45)))
private theorem fact124 : TopologyByExample.TDSpace (sp45) :=
  propLogic10 _ _ _ Shared02.fact1132 Shared03.fact281 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : T1Space (sp45) :=
  propLogic10 _ _ _ Shared03.fact1157 Shared03.fact265 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp71)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact126 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact127 : T1Space TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact128 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact129 : TopologyByExample.TDSpace (sp65) :=
  propLogic70 _ _ _ Shared02.fact28 fact128 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact130 : T1Space (sp65) :=
  propLogic70 _ _ _ Shared02.fact27 fact127 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact131 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact132 : TopologyByExample.KCSpace (sp65) :=
  propLogic70 _ _ _ Shared02.fact13 fact131 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact133 : T2Space (sp65) :=
  propLogic70 _ _ _ Shared02.fact12 fact126 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact134 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact135 : TopologyByExample.DSpace (sp65) :=
  propLogic70 _ _ _ Shared02.fact24 fact134 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact136 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact131 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact137 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic70 _ _ _ Shared02.fact23 fact136 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact138 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact126 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact139 : TopologyByExample.SoberSpace (sp65) :=
  propLogic70 _ _ _ Shared02.fact21 fact138 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact140 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic13 _ _ _ Shared02.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact141 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic13 _ _ _ Shared02.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact142 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic13 _ _ _ Shared02.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact143 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic13 _ _ _ Shared02.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact144 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic13 _ _ _ Shared02.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact145 : ¬(CompactSpace (sp65)) :=
  propLogic13 _ _ _ Shared02.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact146 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic13 _ _ _ Shared02.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact147 : ¬(PrespectralSpace (sp65)) :=
  propLogic13 _ _ _ Shared02.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact148 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact131 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact149 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic70 _ _ _ Shared02.fact14 fact148 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact150 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic13 _ _ _ Shared02.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact151 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact152 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact151 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact153 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact152 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact154 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact153 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact155 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic25 _ _ _ fact154 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact156 : ¬(Finite (sp65)) :=
  propLogic13 _ _ _ Shared02.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact157 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact158 : Countable (sp65) :=
  propLogic70 _ _ _ Shared02.fact3 fact157 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact159 : ¬(FirstCountableTopology (sp65)) :=
  propLogic13 _ _ _ Shared02.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : ¬(SecondCountableTopology (sp65)) :=
  propLogic13 _ _ _ Shared02.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact161 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact162 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic59 _ _ _ _ fact157 fact127 fact161 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition163 : Nonempty TopologyByExample.KirchSpace := by
  have h352 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h352
private theorem fact164 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h353 : Nonempty TopologyByExample.KirchSpace := condition163
  propLogic3 _ _ fact162 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact165 : ¬(BaireSpace (sp65)) :=
  propLogic25 _ _ _ fact164 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact166 : T0Space TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact127 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact167 : T0Space (sp65) :=
  propLogic70 _ _ _ Shared02.fact10 fact166 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact168 : TopologyByExample.TDSpace (sp36) :=
  propLogic30 _ _ _ Shared03.fact108 Shared03.fact624 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact169 : ¬(T1Space (sp36)) :=
  propLogic28 _ _ _ Shared03.fact626 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact170 : ¬(TopologyByExample.KCSpace (sp36)) :=
  propLogic28 _ _ _ Shared03.fact618 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact171 : ¬(T2Space (sp36)) :=
  propLogic28 _ _ _ Shared03.fact628 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact172 : TopologyByExample.DSpace (sp36) :=
  propLogic30 _ _ _ Shared03.fact117 Shared03.fact614 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact173 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic28 _ _ _ Shared03.fact629 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact174 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic28 _ _ _ Shared03.fact623 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact175 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic27 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact176 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact121 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact177 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact102 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact178 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact179 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic30 _ _ _ Shared03.fact113 Shared03.fact612 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact180 : ¬(CompactSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact181 : LocallyCompactSpace (sp36) :=
  propLogic30 _ _ _ Shared03.fact112 Shared03.fact619 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact182 : ¬(PrespectralSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact183 : ¬(TopologyByExample.CoherentSpace (sp36)) :=
  propLogic28 _ _ _ Shared03.fact610 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact184 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact120 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp36)) :=
  propLogic27 _ _ _ Shared03.fact100 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact186 : ¬(Finite (sp36)) :=
  propLogic27 _ _ _ Shared03.fact118 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact187 : ¬(Countable (sp36)) :=
  propLogic27 _ _ _ Shared03.fact116 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact188 : FirstCountableTopology (sp36) :=
  propLogic30 _ _ _ Shared03.fact119 Shared03.fact616 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact189 : ¬(SecondCountableTopology (sp36)) :=
  propLogic27 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact190 : ¬(BaireSpace (sp36)) :=
  propLogic28 _ _ _ Shared03.fact608 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact191 : T0Space (sp36) :=
  propLogic30 _ _ _ Shared03.fact124 Shared03.fact625 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact192 : TopologyByExample.TDSpace (sp41) :=
  propLogic30 _ _ _ Shared03.fact108 Shared02.fact476 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact193 : T1Space (sp41) :=
  propLogic30 _ _ _ Shared03.fact91 Shared00.fact769 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact194 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic28 _ _ _ Shared00.fact757 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact195 : ¬(T2Space (sp41)) :=
  propLogic28 _ _ _ Shared00.fact770 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact196 : TopologyByExample.DSpace (sp41) :=
  propLogic30 _ _ _ Shared03.fact117 Shared02.fact454 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact197 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic28 _ _ _ Shared02.fact483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact198 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic28 _ _ _ Shared02.fact473 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact199 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic27 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact200 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact121 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact102 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic30 _ _ _ Shared03.fact113 Shared00.fact749 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(CompactSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : LocallyCompactSpace (sp41) :=
  propLogic30 _ _ _ Shared03.fact112 Shared00.fact758 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(PrespectralSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : ¬(TopologyByExample.CoherentSpace (sp41)) :=
  propLogic28 _ _ _ Shared02.fact448 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact120 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact209 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic27 _ _ _ Shared03.fact100 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact210 : ¬(Finite (sp41)) :=
  propLogic27 _ _ _ Shared03.fact118 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact211 : ¬(Countable (sp41)) :=
  propLogic27 _ _ _ Shared03.fact116 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact212 : FirstCountableTopology (sp41) :=
  propLogic30 _ _ _ Shared03.fact119 Shared02.fact461 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact213 : ¬(SecondCountableTopology (sp41)) :=
  propLogic27 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : ¬(BaireSpace (sp41)) :=
  propLogic28 _ _ _ Shared02.fact443 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact215 : T0Space (sp41) :=
  propLogic30 _ _ _ Shared03.fact124 Shared02.fact479 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact216 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1186 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition217 : Nonempty TopologyByExample.LongRay := by
  have h460 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h460
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition218 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := by
  have h461 : Nonempty TopologyByExample.LongRay := condition217
  let : Nonempty TopologyByExample.LongRay := h461
  have h459 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  exact h459
private theorem fact219 : ¬(T1Space (sp9)) :=
  have _h462 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition218
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact220 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h465 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition218
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact221 : ¬(T2Space (sp9)) :=
  have _h468 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition218
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact222 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1173 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact223 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1189 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact224 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1185 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact225 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic16 _ _ Shared02.fact1147 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact226 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1182 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact227 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1155 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact228 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1159 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact229 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic6 _ _ Shared02.fact1168 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact230 : CompactSpace (sp9) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact231 : LocallyCompactSpace (sp9) :=
  propLogic6 _ _ Shared02.fact1178 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact232 : ¬(PrespectralSpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1163 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact233 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1160 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact234 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1180 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact235 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h497 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition218
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact236 : ¬(Finite (sp9)) :=
  propLogic16 _ _ Shared02.fact1175 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact237 : ¬(Countable (sp9)) :=
  propLogic16 _ _ Shared02.fact1172 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact238 : FirstCountableTopology (sp9) :=
  propLogic6 _ _ Shared02.fact1177 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact239 : ¬(SecondCountableTopology (sp9)) :=
  propLogic16 _ _ Shared02.fact1184 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact240 : ¬(BaireSpace (sp9)) :=
  propLogic16 _ _ Shared02.fact1156 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact241 : T0Space (sp9) :=
  propLogic6 _ _ Shared02.fact1188 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact242 : ¬(TopologyByExample.TDSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact1148 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact243 : ¬(T1Space (sp64)) :=
  propLogic25 _ _ _ Shared02.fact919 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact244 : ¬(TopologyByExample.KCSpace (sp64)) :=
  propLogic25 _ _ _ Shared00.fact942 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact245 : ¬(T2Space (sp64)) :=
  propLogic25 _ _ _ Shared00.fact946 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact246 : ¬(TopologyByExample.DSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact323 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact247 : ¬(TopologyByExample.WellFilteredSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact350 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact248 : ¬(TopologyByExample.SoberSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact351 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact249 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic13 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact250 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic13 _ _ _ Shared03.fact121 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact251 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic13 _ _ _ Shared03.fact102 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact252 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic13 _ _ _ Shared03.fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact253 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact113 Shared03.fact1137 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact254 : ¬(CompactSpace (sp64)) :=
  propLogic13 _ _ _ Shared03.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact255 : LocallyCompactSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact112 Shared03.fact1136 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact256 : ¬(PrespectralSpace (sp64)) :=
  propLogic13 _ _ _ Shared03.fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact257 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic70 _ _ _ Shared03.fact110 Shared03.fact1128 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact258 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic13 _ _ _ Shared03.fact120 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact259 : ¬(ZeroDimensionalSpace (sp64)) :=
  propLogic13 _ _ _ Shared03.fact100 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact260 : ¬(Finite (sp64)) :=
  propLogic13 _ _ _ Shared03.fact118 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact261 : ¬(Countable (sp64)) :=
  propLogic13 _ _ _ Shared03.fact116 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact262 : FirstCountableTopology (sp64) :=
  propLogic70 _ _ _ Shared03.fact119 Shared03.fact327 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact263 : ¬(SecondCountableTopology (sp64)) :=
  propLogic13 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact264 : ¬(BaireSpace (sp64)) :=
  propLogic25 _ _ _ Shared03.fact1124 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact265 : T0Space (sp64) :=
  propLogic70 _ _ _ Shared03.fact124 Shared03.fact349 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact266 : ¬(TopologyByExample.TDSpace (sp44)) :=
  propLogic28 _ _ _ Shared01.fact650 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : ¬(T1Space (sp44)) :=
  propLogic28 _ _ _ Shared01.fact652 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : ¬(TopologyByExample.KCSpace (sp44)) :=
  propLogic28 _ _ _ Shared01.fact645 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : ¬(T2Space (sp44)) :=
  propLogic28 _ _ _ Shared01.fact654 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : TopologyByExample.DSpace (sp44) :=
  propLogic30 _ _ _ Shared03.fact117 Shared01.fact641 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact271 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic28 _ _ _ Shared01.fact655 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic28 _ _ _ Shared01.fact649 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact273 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic27 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact274 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact121 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact102 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact276 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic30 _ _ _ Shared03.fact113 Shared01.fact639 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact278 : ¬(CompactSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact279 : LocallyCompactSpace (sp44) :=
  propLogic30 _ _ _ Shared03.fact112 Shared01.fact646 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact280 : ¬(PrespectralSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact281 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic30 _ _ _ Shared03.fact110 Shared01.fact635 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact282 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact120 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact283 : ¬(ZeroDimensionalSpace (sp44)) :=
  propLogic27 _ _ _ Shared03.fact100 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact284 : ¬(Finite (sp44)) :=
  propLogic27 _ _ _ Shared03.fact118 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact285 : ¬(Countable (sp44)) :=
  propLogic27 _ _ _ Shared03.fact116 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact286 : FirstCountableTopology (sp44) :=
  propLogic30 _ _ _ Shared03.fact119 Shared01.fact643 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact287 : ¬(SecondCountableTopology (sp44)) :=
  propLogic27 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact288 : ¬(BaireSpace (sp44)) :=
  propLogic28 _ _ _ Shared01.fact632 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact289 : T0Space (sp44) :=
  propLogic30 _ _ _ Shared03.fact124 Shared01.fact651 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact290 : TopologyByExample.TDSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact108 Shared01.fact394 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact291 : ¬(T1Space (sp49)) :=
  propLogic25 _ _ _ Shared01.fact397 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact292 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic25 _ _ _ Shared01.fact387 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact293 : ¬(T2Space (sp49)) :=
  propLogic25 _ _ _ Shared01.fact398 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact294 : TopologyByExample.DSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact117 Shared01.fact379 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact295 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic25 _ _ _ Shared01.fact399 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact296 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic25 _ _ _ Shared01.fact393 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact297 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic13 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact298 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact121 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact299 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact102 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact300 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact301 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact113 Shared01.fact377 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact302 : ¬(CompactSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact303 : LocallyCompactSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact112 Shared01.fact388 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact304 : ¬(PrespectralSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact305 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic70 _ _ _ Shared03.fact110 Shared01.fact372 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact306 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact120 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact307 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic13 _ _ _ Shared03.fact100 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact308 : ¬(Finite (sp49)) :=
  propLogic13 _ _ _ Shared03.fact118 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact309 : ¬(Countable (sp49)) :=
  propLogic13 _ _ _ Shared03.fact116 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact310 : FirstCountableTopology (sp49) :=
  propLogic70 _ _ _ Shared03.fact119 Shared01.fact386 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact311 : ¬(SecondCountableTopology (sp49)) :=
  propLogic13 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact312 : ¬(BaireSpace (sp49)) :=
  propLogic25 _ _ _ Shared01.fact368 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact313 : T0Space (sp49) :=
  propLogic70 _ _ _ Shared03.fact124 Shared01.fact396 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact314 : TopologyByExample.TDSpace (sp69) :=
  propLogic18 _ _ _ Shared03.fact108 Shared03.fact596 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact315 : T1Space (sp69) :=
  propLogic18 _ _ _ Shared03.fact91 Shared03.fact563 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact316 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact617 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact317 : ¬(T2Space (sp69)) :=
  propLogic14 _ _ _ Shared03.fact627 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact318 : TopologyByExample.DSpace (sp69) :=
  propLogic18 _ _ _ Shared03.fact117 Shared03.fact564 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact319 : ¬(TopologyByExample.WellFilteredSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact565 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact320 : ¬(TopologyByExample.SoberSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact566 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact321 : ¬(AlexandrovDiscrete (sp69)) :=
  propLogic14 _ _ _ Shared03.fact559 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact322 : ¬(TopologyByExample.ScottTopologySpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact597 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact323 : ¬(TopologyByExample.BSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact568 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact324 : ¬(TopologyByExample.CSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact567 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact325 : TopologyByExample.CoreCompactSpace (sp69) :=
  propLogic18 _ _ _ Shared03.fact113 Shared03.fact584 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact326 : ¬(CompactSpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact327 : LocallyCompactSpace (sp69) :=
  propLogic18 _ _ _ Shared03.fact112 Shared03.fact583 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact328 : ¬(PrespectralSpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact329 : TopologyByExample.CoherentSpace (sp69) :=
  propLogic18 _ _ _ Shared03.fact110 Shared02.fact187 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact330 : ¬(TopologicalSpace.NoetherianSpace (sp69)) :=
  propLogic20 _ _ _ Shared03.fact120 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact331 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact631 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact332 : ¬(Finite (sp69)) :=
  propLogic14 _ _ _ Shared03.fact590 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact333 : ¬(Countable (sp69)) :=
  propLogic20 _ _ _ Shared03.fact116 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact334 : FirstCountableTopology (sp69) :=
  propLogic18 _ _ _ Shared03.fact119 Shared03.fact593 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact335 : ¬(SecondCountableTopology (sp69)) :=
  propLogic20 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact336 : ¬(BaireSpace (sp69)) :=
  propLogic14 _ _ _ Shared03.fact573 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact337 : T0Space (sp69) :=
  propLogic18 _ _ _ Shared03.fact124 Shared03.fact602 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact338 : ¬(TopologyByExample.TDSpace (sp39)) :=
  propLogic16 _ _ fact242 («conditional_rule.open-extension-t-d» (X := (sp64)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition339 : Nonempty (sp64) := by
  have h707 : Nonempty TopologyByExample.LongRay := condition217
  let : Nonempty TopologyByExample.LongRay := h707
  have h706 : Nonempty (sp64) := inferInstance
  exact h706
private theorem fact340 : ¬(T1Space (sp39)) :=
  have _h708 : Nonempty (sp64) := condition339
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp64)))
private theorem fact341 : ¬(TopologyByExample.KCSpace (sp39)) :=
  have _h711 : Nonempty (sp64) := condition339
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp64)))
private theorem fact342 : ¬(T2Space (sp39)) :=
  have _h714 : Nonempty (sp64) := condition339
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp64)))
private theorem fact343 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic16 _ _ fact246 («conditional_rule.open-extension-d-space» (X := (sp64)))
private theorem fact344 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic16 _ _ fact247 («conditional_rule.open-extension-well-filtered» (X := (sp64)))
private theorem fact345 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic16 _ _ fact248 («conditional_rule.open-extension-sober» (X := (sp64)))
private theorem fact346 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic16 _ _ fact249 («conditional_rule.open-extension-alexandrov» (X := (sp64)))
private theorem fact347 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic16 _ _ fact250 («conditional_rule.open-extension-scott» (X := (sp64)))
private theorem fact348 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic16 _ _ fact251 («conditional_rule.open-extension-b-space» (X := (sp64)))
private theorem fact349 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic16 _ _ fact252 («conditional_rule.open-extension-c-space» (X := (sp64)))
private theorem fact350 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic6 _ _ fact253 («conditional_rule.open-extension-core-compact» (X := (sp64)))
private theorem fact351 : CompactSpace (sp39) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp64)))
private theorem fact352 : LocallyCompactSpace (sp39) :=
  propLogic6 _ _ fact255 («conditional_rule.open-extension-locally-compact» (X := (sp64)))
private theorem fact353 : ¬(PrespectralSpace (sp39)) :=
  propLogic16 _ _ fact256 («conditional_rule.open-extension-compact-open-basis» (X := (sp64)))
private theorem fact354 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic6 _ _ fact257 («conditional_rule.open-extension-coherent» (X := (sp64)))
private theorem fact355 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic16 _ _ fact258 («conditional_rule.open-extension-noetherian» (X := (sp64)))
private theorem fact356 : ¬(ZeroDimensionalSpace (sp39)) :=
  have _h743 : Nonempty (sp64) := condition339
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact357 : ¬(Finite (sp39)) :=
  propLogic16 _ _ fact260 («conditional_rule.open-extension-finite» (X := (sp64)))
private theorem fact358 : ¬(Countable (sp39)) :=
  propLogic16 _ _ fact261 («conditional_rule.open-extension-countable» (X := (sp64)))
private theorem fact359 : FirstCountableTopology (sp39) :=
  propLogic6 _ _ fact262 («conditional_rule.open-extension-first-countable» (X := (sp64)))
private theorem fact360 : ¬(SecondCountableTopology (sp39)) :=
  propLogic16 _ _ fact263 («conditional_rule.open-extension-second-countable» (X := (sp64)))
private theorem fact361 : ¬(BaireSpace (sp39)) :=
  propLogic16 _ _ fact264 («conditional_rule.open-extension-baire» (X := (sp64)))
private theorem fact362 : T0Space (sp39) :=
  propLogic6 _ _ fact265 («conditional_rule.open-extension-t0» (X := (sp64)))
private theorem fact363 : TopologyByExample.TDSpace (sp50) :=
  propLogic6 _ _ fact314 («conditional_rule.open-extension-t-d» (X := (sp69)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition364 : Nonempty (sp69) := by
  have h761 : Nonempty TopologyByExample.LongRay := condition217
  let : Nonempty TopologyByExample.LongRay := h761
  have h760 : Nonempty (sp69) := inferInstance
  exact h760
private theorem fact365 : ¬(T1Space (sp50)) :=
  have _h762 : Nonempty (sp69) := condition364
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp69)))
private theorem fact366 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h765 : Nonempty (sp69) := condition364
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp69)))
private theorem fact367 : ¬(T2Space (sp50)) :=
  have _h768 : Nonempty (sp69) := condition364
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp69)))
private theorem fact368 : TopologyByExample.DSpace (sp50) :=
  propLogic6 _ _ fact318 («conditional_rule.open-extension-d-space» (X := (sp69)))
private theorem fact369 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic16 _ _ fact319 («conditional_rule.open-extension-well-filtered» (X := (sp69)))
private theorem fact370 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic16 _ _ fact320 («conditional_rule.open-extension-sober» (X := (sp69)))
private theorem fact371 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic16 _ _ fact321 («conditional_rule.open-extension-alexandrov» (X := (sp69)))
private theorem fact372 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic16 _ _ fact322 («conditional_rule.open-extension-scott» (X := (sp69)))
private theorem fact373 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic16 _ _ fact323 («conditional_rule.open-extension-b-space» (X := (sp69)))
private theorem fact374 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic16 _ _ fact324 («conditional_rule.open-extension-c-space» (X := (sp69)))
private theorem fact375 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic6 _ _ fact325 («conditional_rule.open-extension-core-compact» (X := (sp69)))
private theorem fact376 : CompactSpace (sp50) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp69)))
private theorem fact377 : LocallyCompactSpace (sp50) :=
  propLogic6 _ _ fact327 («conditional_rule.open-extension-locally-compact» (X := (sp69)))
private theorem fact378 : ¬(PrespectralSpace (sp50)) :=
  propLogic16 _ _ fact328 («conditional_rule.open-extension-compact-open-basis» (X := (sp69)))
private theorem fact379 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic6 _ _ fact329 («conditional_rule.open-extension-coherent» (X := (sp69)))
private theorem fact380 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic16 _ _ fact330 («conditional_rule.open-extension-noetherian» (X := (sp69)))
private theorem fact381 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h797 : Nonempty (sp69) := condition364
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact382 : ¬(Finite (sp50)) :=
  propLogic16 _ _ fact332 («conditional_rule.open-extension-finite» (X := (sp69)))
private theorem fact383 : ¬(Countable (sp50)) :=
  propLogic16 _ _ fact333 («conditional_rule.open-extension-countable» (X := (sp69)))
private theorem fact384 : FirstCountableTopology (sp50) :=
  propLogic6 _ _ fact334 («conditional_rule.open-extension-first-countable» (X := (sp69)))
private theorem fact385 : ¬(SecondCountableTopology (sp50)) :=
  propLogic16 _ _ fact335 («conditional_rule.open-extension-second-countable» (X := (sp69)))
private theorem fact386 : ¬(BaireSpace (sp50)) :=
  propLogic16 _ _ fact336 («conditional_rule.open-extension-baire» (X := (sp69)))
private theorem fact387 : T0Space (sp50) :=
  propLogic6 _ _ fact337 («conditional_rule.open-extension-t0» (X := (sp69)))
private theorem fact388 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h812 : Nonempty (sp71) := condition24
  have _h813 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared01.fact289 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact389 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h816 : Nonempty (sp71) := condition24
  have _h817 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic31 _ _ _ _ _ Shared01.fact309 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact390 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h820 : Nonempty (sp71) := condition24
  have _h821 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared01.fact288 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact391 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h824 : Nonempty (sp71) := condition24
  have _h825 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared01.fact294 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact392 : ¬(PrespectralSpace (sp53)) :=
  have _h828 : Nonempty (sp71) := condition24
  have _h829 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared01.fact287 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact393 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h832 : Nonempty (sp71) := condition24
  have _h833 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared01.fact306 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact394 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h836 : Nonempty (sp71) := condition24
  have _h837 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared01.fact314 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact395 : ¬(Finite (sp53)) :=
  have _h840 : Nonempty (sp71) := condition24
  have _h841 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared01.fact307 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact396 : ¬(Countable (sp53)) :=
  have _h844 : Nonempty (sp71) := condition24
  have _h845 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic13 _ _ _ Shared01.fact304 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact397 : FirstCountableTopology (sp71) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact398 : FirstCountableTopology (sp53) :=
  propLogic9 _ _ _ fact397 Shared03.fact177 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact399 : SecondCountableTopology (sp71) :=
  have h852 : Finite Bool := inferInstance
  let : Finite Bool := h852
  have h853 : Countable Bool := (by
    let I := Bool
    let h_finite := h852
    exact (inferInstance))
  let : Countable Bool := h853
  (by
    let I := Bool
    let h_finite := h852
    let h_countable := h853
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact400 : SecondCountableTopology (sp53) :=
  propLogic9 _ _ _ fact399 Shared03.fact180 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp71)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact401 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact650 («conditional_rule.sum-t-d» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact402 : ¬(T1Space (sp32)) :=
  propLogic28 _ _ _ Shared01.fact652 («conditional_rule.sum-t1» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact403 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic27 _ _ _ Shared01.fact308 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact404 : ¬(T2Space (sp32)) :=
  propLogic27 _ _ _ Shared01.fact312 («conditional_rule.sum-t2» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact405 : TopologyByExample.DSpace (sp32) :=
  propLogic30 _ _ _ Shared03.fact1158 Shared01.fact641 («conditional_rule.sum-d-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact406 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact655 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact407 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact649 («conditional_rule.sum-sober» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact408 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic27 _ _ _ Shared01.fact289 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact409 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic27 _ _ _ Shared01.fact309 («conditional_rule.sum-scott» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact410 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic27 _ _ _ Shared01.fact288 («conditional_rule.sum-b-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact411 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic27 _ _ _ Shared01.fact294 («conditional_rule.sum-c-space» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact412 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic30 _ _ _ Shared03.fact1153 Shared01.fact639 («conditional_rule.sum-core-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact413 : ¬(CompactSpace (sp32)) :=
  propLogic27 _ _ _ Shared01.fact298 («conditional_rule.sum-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : LocallyCompactSpace (sp32) :=
  propLogic30 _ _ _ Shared03.fact1152 Shared01.fact646 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact415 : ¬(PrespectralSpace (sp32)) :=
  propLogic27 _ _ _ Shared01.fact287 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact416 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic27 _ _ _ Shared01.fact295 («conditional_rule.sum-coherent» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact417 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic27 _ _ _ Shared01.fact306 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact418 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic27 _ _ _ Shared01.fact314 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact419 : ¬(Finite (sp32)) :=
  propLogic27 _ _ _ Shared01.fact307 («conditional_rule.sum-finite» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact420 : ¬(Countable (sp32)) :=
  propLogic27 _ _ _ Shared01.fact304 («conditional_rule.sum-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact421 : FirstCountableTopology (sp32) :=
  propLogic30 _ _ _ fact397 Shared01.fact643 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact422 : SecondCountableTopology (sp32) :=
  propLogic30 _ _ _ fact399 Shared01.fact648 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact423 : ¬(BaireSpace (sp32)) :=
  propLogic28 _ _ _ Shared01.fact632 («conditional_rule.sum-baire» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact424 : T0Space (sp32) :=
  propLogic30 _ _ _ Shared03.fact1162 Shared01.fact651 («conditional_rule.sum-t0» (X := (sp71)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact425 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic27 _ _ _ Shared03.fact877 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact426 : ¬(T1Space (sp6)) :=
  propLogic27 _ _ _ Shared01.fact324 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact427 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic27 _ _ _ Shared01.fact322 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact428 : ¬(T2Space (sp6)) :=
  propLogic27 _ _ _ Shared01.fact325 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact429 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact624 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact430 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic28 _ _ _ fact429 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact431 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact643 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact432 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic28 _ _ _ fact431 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact433 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact637 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact434 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic28 _ _ _ fact433 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact435 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic27 _ _ _ Shared03.fact878 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact436 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact632 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact437 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic28 _ _ _ fact436 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact438 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact610 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact439 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic28 _ _ _ fact438 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact440 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact613 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact441 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic28 _ _ _ fact440 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact442 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic30 _ _ _ Shared03.fact837 Shared02.fact622 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact443 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic30 _ _ _ Shared03.fact892 fact442 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact444 : ¬(CompactSpace (sp27)) :=
  propLogic27 _ _ _ Shared03.fact830 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact445 : ¬(CompactSpace (sp6)) :=
  propLogic28 _ _ _ fact444 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact446 : LocallyCompactSpace (sp27) :=
  propLogic30 _ _ _ Shared03.fact836 Shared02.fact630 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact447 : LocallyCompactSpace (sp6) :=
  propLogic30 _ _ _ Shared03.fact891 fact446 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact448 : PrespectralSpace (sp27) :=
  propLogic30 _ _ _ Shared03.fact834 Shared02.fact619 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact449 : PrespectralSpace (sp6) :=
  propLogic30 _ _ _ Shared03.fact889 fact448 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact450 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact614 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact451 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic28 _ _ _ fact450 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact452 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic27 _ _ _ Shared03.fact851 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact453 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic28 _ _ _ fact452 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact454 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic27 _ _ _ Shared01.fact327 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact455 : ¬(Finite (sp6)) :=
  propLogic27 _ _ _ Shared02.fact1206 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact456 : ¬(Countable (sp27)) :=
  propLogic28 _ _ _ Shared02.fact623 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact457 : ¬(Countable (sp6)) :=
  propLogic28 _ _ _ fact456 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact458 : FirstCountableTopology (sp27) :=
  propLogic30 _ _ _ Shared03.fact842 Shared02.fact627 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact459 : FirstCountableTopology (sp6) :=
  propLogic30 _ _ _ Shared03.fact898 fact458 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact460 : SecondCountableTopology (sp27) :=
  propLogic30 _ _ _ Shared03.fact858 Shared02.fact634 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact461 : SecondCountableTopology (sp6) :=
  propLogic30 _ _ _ Shared03.fact897 fact460 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact462 : ¬(BaireSpace (sp27)) :=
  propLogic28 _ _ _ Shared02.fact612 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact463 : ¬(BaireSpace (sp6)) :=
  propLogic28 _ _ _ fact462 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact464 : T0Space (sp27) :=
  propLogic30 _ _ _ Shared03.fact862 Shared02.fact639 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact465 : T0Space (sp6) :=
  propLogic30 _ _ _ Shared03.fact876 fact464 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact466 : TopologyByExample.TDSpace (sp27) :=
  propLogic30 _ _ _ Shared02.fact389 Shared02.fact638 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact467 : ¬(T1Space (sp27)) :=
  propLogic27 _ _ _ Shared03.fact867 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact468 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic27 _ _ _ Shared03.fact848 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact469 : ¬(T2Space (sp27)) :=
  propLogic27 _ _ _ Shared03.fact872 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact470 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic28 _ _ _ Shared02.fact609 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact471 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic27 _ _ _ Shared03.fact847 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact472 : ¬(Finite (sp27)) :=
  propLogic27 _ _ _ Shared03.fact840 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact473 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic13 _ _ _ Shared01.fact650 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact474 : ¬(T1Space (sp11)) :=
  propLogic13 _ _ _ Shared01.fact652 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact475 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic13 _ _ _ Shared01.fact645 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact476 : ¬(T2Space (sp11)) :=
  propLogic13 _ _ _ Shared01.fact654 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact477 : TopologyByExample.DSpace (sp52) :=
  propLogic10 _ _ _ Shared03.fact854 Shared03.fact430 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact478 : TopologyByExample.DSpace (sp11) :=
  propLogic70 _ _ _ Shared01.fact641 fact477 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact479 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic13 _ _ _ Shared01.fact655 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact480 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic13 _ _ _ Shared01.fact649 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact481 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic13 _ _ _ Shared01.fact630 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact482 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic13 _ _ _ Shared01.fact647 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact483 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic13 _ _ _ Shared01.fact631 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact484 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic13 _ _ _ Shared01.fact633 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact485 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic10 _ _ _ Shared03.fact837 Shared03.fact427 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact486 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic70 _ _ _ Shared01.fact639 fact485 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition487 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1029 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1029
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition488 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1031 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1031
private theorem fact489 : ¬(CompactSpace (sp52)) :=
  have _h1030 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h1032 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic20 _ _ _ Shared03.fact830 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact490 : ¬(CompactSpace (sp11)) :=
  propLogic25 _ _ _ fact489 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact491 : LocallyCompactSpace (sp52) :=
  propLogic10 _ _ _ Shared03.fact836 Shared03.fact426 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact492 : LocallyCompactSpace (sp11) :=
  propLogic70 _ _ _ Shared01.fact646 fact491 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact493 : PrespectralSpace (sp52) :=
  propLogic10 _ _ _ Shared03.fact834 Shared03.fact424 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact494 : PrespectralSpace (sp11) :=
  propLogic70 _ _ _ Shared01.fact638 fact493 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact495 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h1045 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h1046 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic81 _ _ _ _ _ Shared03.fact422 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact496 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic25 _ _ _ fact495 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact497 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1051 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h1052 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic14 _ _ _ Shared03.fact487 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact498 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic25 _ _ _ fact497 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact499 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic13 _ _ _ Shared01.fact658 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact500 : ¬(Finite (sp11)) :=
  propLogic13 _ _ _ Shared01.fact642 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact501 : ¬(Countable (sp52)) :=
  have _h1061 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h1062 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic14 _ _ _ Shared03.fact474 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact502 : ¬(Countable (sp11)) :=
  propLogic25 _ _ _ fact501 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact503 : FirstCountableTopology (sp52) :=
  propLogic10 _ _ _ Shared03.fact842 Shared03.fact482 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact504 : FirstCountableTopology (sp11) :=
  propLogic70 _ _ _ Shared01.fact643 fact503 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact505 : SecondCountableTopology (sp52) :=
  propLogic10 _ _ _ Shared03.fact858 Shared03.fact481 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact506 : SecondCountableTopology (sp11) :=
  propLogic70 _ _ _ Shared01.fact648 fact505 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact507 : ¬(BaireSpace (sp11)) :=
  propLogic13 _ _ _ Shared01.fact632 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact508 : T0Space (sp52) :=
  propLogic10 _ _ _ Shared03.fact862 Shared03.fact439 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact509 : T0Space (sp11) :=
  propLogic70 _ _ _ Shared01.fact651 fact508 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact510 : TopologyByExample.TDSpace (sp35) :=
  propLogic30 _ _ _ Shared02.fact389 Shared02.fact476 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact511 : ¬(T1Space (sp35)) :=
  propLogic27 _ _ _ Shared03.fact867 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact512 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic27 _ _ _ Shared03.fact848 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact513 : ¬(T2Space (sp35)) :=
  propLogic27 _ _ _ Shared03.fact872 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact514 : TopologyByExample.DSpace (sp35) :=
  propLogic30 _ _ _ Shared03.fact854 Shared02.fact454 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact515 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic28 _ _ _ Shared02.fact483 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact516 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic28 _ _ _ Shared02.fact473 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact517 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic28 _ _ _ Shared02.fact437 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact518 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic28 _ _ _ Shared02.fact469 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact519 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic28 _ _ _ Shared02.fact441 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact520 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic28 _ _ _ Shared02.fact445 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact521 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic30 _ _ _ Shared03.fact837 Shared00.fact749 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact522 : ¬(CompactSpace (sp35)) :=
  propLogic27 _ _ _ Shared03.fact830 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact523 : LocallyCompactSpace (sp35) :=
  propLogic30 _ _ _ Shared03.fact836 Shared00.fact758 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact524 : PrespectralSpace (sp35) :=
  propLogic30 _ _ _ Shared03.fact834 Shared00.fact746 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact525 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic28 _ _ _ Shared02.fact448 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact526 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic27 _ _ _ Shared03.fact851 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact527 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic27 _ _ _ Shared03.fact847 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact528 : ¬(Finite (sp35)) :=
  propLogic27 _ _ _ Shared03.fact840 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact529 : ¬(Countable (sp35)) :=
  propLogic28 _ _ _ Shared02.fact451 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact530 : FirstCountableTopology (sp35) :=
  propLogic30 _ _ _ Shared03.fact842 Shared02.fact461 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact531 : SecondCountableTopology (sp35) :=
  propLogic30 _ _ _ Shared03.fact858 Shared02.fact471 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact532 : ¬(BaireSpace (sp35)) :=
  propLogic28 _ _ _ Shared02.fact443 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact533 : T0Space (sp35) :=
  propLogic30 _ _ _ Shared03.fact862 Shared02.fact479 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact534 : TopologyByExample.TDSpace (sp62) :=
  propLogic70 _ _ _ Shared00.fact423 Shared03.fact184 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact535 : ¬(T1Space (sp62)) :=
  propLogic25 _ _ _ Shared03.fact185 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact536 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic25 _ _ _ Shared03.fact178 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact537 : ¬(T2Space (sp62)) :=
  propLogic25 _ _ _ Shared03.fact186 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact538 : ¬(TopologyByExample.DSpace (sp62)) :=
  propLogic25 _ _ _ Shared03.fact175 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact539 : ¬(TopologyByExample.WellFilteredSpace (sp62)) :=
  propLogic25 _ _ _ Shared03.fact182 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact540 : ¬(TopologyByExample.SoberSpace (sp62)) :=
  propLogic25 _ _ _ Shared03.fact183 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact541 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic13 _ _ _ Shared00.fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact542 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact543 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact402 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact544 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact401 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact545 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact546 : ¬(CompactSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact547 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact400 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact548 : ¬(PrespectralSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact409 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact549 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic70 _ _ _ Shared00.fact405 Shared03.fact169 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact550 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact422 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact551 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact427 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact552 : ¬(Finite (sp62)) :=
  propLogic13 _ _ _ Shared00.fact419 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact553 : ¬(Countable (sp62)) :=
  propLogic13 _ _ _ Shared00.fact416 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact554 : FirstCountableTopology (sp62) :=
  propLogic70 _ _ _ Shared00.fact421 Shared03.fact177 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact555 : SecondCountableTopology (sp62) :=
  propLogic70 _ _ _ Shared00.fact420 Shared03.fact180 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact556 : ¬(BaireSpace (sp62)) :=
  propLogic25 _ _ _ Shared03.fact166 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact557 : T0Space (sp62) :=
  propLogic70 _ _ _ Shared00.fact425 Shared03.fact181 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact558 : TopologyByExample.TDSpace (sp38) :=
  propLogic6 _ _ fact534 («conditional_rule.open-extension-t-d» (X := (sp62)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition559 : Nonempty (sp62) := by
  have h1179 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h1179
  have h1178 : Nonempty (sp62) := inferInstance
  exact h1178
private theorem fact560 : ¬(T1Space (sp38)) :=
  have _h1180 : Nonempty (sp62) := condition559
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp62)))
private theorem fact561 : ¬(TopologyByExample.KCSpace (sp38)) :=
  have _h1183 : Nonempty (sp62) := condition559
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp62)))
private theorem fact562 : ¬(T2Space (sp38)) :=
  have _h1186 : Nonempty (sp62) := condition559
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp62)))
private theorem fact563 : ¬(TopologyByExample.DSpace (sp38)) :=
  propLogic16 _ _ fact538 («conditional_rule.open-extension-d-space» (X := (sp62)))
private theorem fact564 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic16 _ _ fact539 («conditional_rule.open-extension-well-filtered» (X := (sp62)))
private theorem fact565 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic16 _ _ fact540 («conditional_rule.open-extension-sober» (X := (sp62)))
private theorem fact566 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic16 _ _ fact541 («conditional_rule.open-extension-alexandrov» (X := (sp62)))
private theorem fact567 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic16 _ _ fact542 («conditional_rule.open-extension-scott» (X := (sp62)))
private theorem fact568 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic16 _ _ fact543 («conditional_rule.open-extension-b-space» (X := (sp62)))
private theorem fact569 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic16 _ _ fact544 («conditional_rule.open-extension-c-space» (X := (sp62)))
private theorem fact570 : ¬(TopologyByExample.CoreCompactSpace (sp38)) :=
  propLogic16 _ _ fact545 («conditional_rule.open-extension-core-compact» (X := (sp62)))
private theorem fact571 : CompactSpace (sp38) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp62)))
private theorem fact572 : ¬(LocallyCompactSpace (sp38)) :=
  propLogic16 _ _ fact547 («conditional_rule.open-extension-locally-compact» (X := (sp62)))
private theorem fact573 : ¬(PrespectralSpace (sp38)) :=
  propLogic16 _ _ fact548 («conditional_rule.open-extension-compact-open-basis» (X := (sp62)))
private theorem fact574 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic6 _ _ fact549 («conditional_rule.open-extension-coherent» (X := (sp62)))
private theorem fact575 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic16 _ _ fact550 («conditional_rule.open-extension-noetherian» (X := (sp62)))
private theorem fact576 : ¬(ZeroDimensionalSpace (sp38)) :=
  have _h1215 : Nonempty (sp62) := condition559
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp62)))
private theorem fact577 : ¬(Finite (sp38)) :=
  propLogic16 _ _ fact552 («conditional_rule.open-extension-finite» (X := (sp62)))
private theorem fact578 : ¬(Countable (sp38)) :=
  propLogic16 _ _ fact553 («conditional_rule.open-extension-countable» (X := (sp62)))
private theorem fact579 : FirstCountableTopology (sp38) :=
  propLogic6 _ _ fact554 («conditional_rule.open-extension-first-countable» (X := (sp62)))
private theorem fact580 : SecondCountableTopology (sp38) :=
  propLogic6 _ _ fact555 («conditional_rule.open-extension-second-countable» (X := (sp62)))
private theorem fact581 : ¬(BaireSpace (sp38)) :=
  propLogic16 _ _ fact556 («conditional_rule.open-extension-baire» (X := (sp62)))
private theorem fact582 : T0Space (sp38) :=
  propLogic6 _ _ fact557 («conditional_rule.open-extension-t0» (X := (sp62)))
private theorem fact583 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact584 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1232 : Nonempty TopologyByExample.KirchSpace := condition163
  propLogic1 _ _ fact161 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact585 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic42 _ _ _ fact583 fact584 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact586 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic12 _ _ _ fact127 fact585 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact587 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact128 fact586 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact588 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic24 _ _ _ fact126 fact152 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact589 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact588 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact590 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact591 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact590 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact592 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic26 _ _ _ fact138 fact589 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact593 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact594 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic125 _ _ _ _ fact593 fact126 fact152 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact595 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact594 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact596 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact589 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact597 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact595 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact598 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic126 _ _ _ fact161 fact584 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact599 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic12 _ _ _ fact166 fact598 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact600 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic34 _ _ _ fact157 fact593 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact601 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic27 _ _ _ Shared03.fact877 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact602 : ¬(T1Space (sp16)) :=
  propLogic27 _ _ _ Shared01.fact324 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact603 : ¬(TopologyByExample.KCSpace (sp16)) :=
  propLogic27 _ _ _ Shared01.fact322 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact604 : ¬(T2Space (sp16)) :=
  propLogic27 _ _ _ Shared01.fact325 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact605 : ¬(TopologyByExample.DSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact587 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact606 : ¬(TopologyByExample.DSpace (sp16)) :=
  propLogic28 _ _ _ fact605 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact607 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact604 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact608 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic28 _ _ _ fact607 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact609 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact600 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact610 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic28 _ _ _ fact609 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact611 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic27 _ _ _ Shared03.fact878 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact612 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact598 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact613 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic28 _ _ _ fact612 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact614 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact569 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact615 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic28 _ _ _ fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact616 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact575 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact617 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic28 _ _ _ fact616 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact618 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic30 _ _ _ Shared03.fact837 Shared03.fact585 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact619 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic30 _ _ _ Shared03.fact892 fact618 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact620 : ¬(CompactSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact830 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact621 : ¬(CompactSpace (sp16)) :=
  propLogic28 _ _ _ fact620 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact622 : LocallyCompactSpace (sp42) :=
  propLogic30 _ _ _ Shared03.fact836 Shared03.fact595 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact623 : LocallyCompactSpace (sp16) :=
  propLogic30 _ _ _ Shared03.fact891 fact622 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact624 : PrespectralSpace (sp42) :=
  propLogic30 _ _ _ Shared03.fact834 Shared03.fact582 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact625 : PrespectralSpace (sp16) :=
  propLogic30 _ _ _ Shared03.fact889 fact624 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact626 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic30 _ _ _ Shared03.fact886 Shared03.fact578 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact627 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic30 _ _ _ Shared03.fact885 fact626 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact628 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact851 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact629 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic28 _ _ _ fact628 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact630 : ¬(ZeroDimensionalSpace (sp16)) :=
  propLogic27 _ _ _ Shared01.fact327 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact631 : ¬(Finite (sp16)) :=
  propLogic27 _ _ _ Shared02.fact1206 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact632 : Countable (sp42) :=
  propLogic30 _ _ _ Shared03.fact857 Shared03.fact586 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact633 : Countable (sp16) :=
  propLogic30 _ _ _ Shared03.fact894 fact632 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact634 : FirstCountableTopology (sp42) :=
  propLogic30 _ _ _ Shared03.fact842 Shared03.fact594 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact635 : FirstCountableTopology (sp16) :=
  propLogic30 _ _ _ Shared03.fact898 fact634 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact636 : SecondCountableTopology (sp42) :=
  propLogic30 _ _ _ Shared03.fact858 Shared03.fact599 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact637 : SecondCountableTopology (sp16) :=
  propLogic30 _ _ _ Shared03.fact897 fact636 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact638 : ¬(BaireSpace (sp42)) :=
  propLogic28 _ _ _ Shared03.fact574 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact639 : ¬(BaireSpace (sp16)) :=
  propLogic28 _ _ _ fact638 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact640 : T0Space (sp42) :=
  propLogic30 _ _ _ Shared03.fact862 Shared03.fact603 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact641 : T0Space (sp16) :=
  propLogic30 _ _ _ Shared03.fact876 fact640 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp42)))
private theorem fact642 : TopologyByExample.TDSpace (sp42) :=
  propLogic30 _ _ _ Shared02.fact389 Shared03.fact601 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact643 : ¬(T1Space (sp42)) :=
  propLogic27 _ _ _ Shared03.fact867 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact644 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact848 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact645 : ¬(T2Space (sp42)) :=
  propLogic27 _ _ _ Shared03.fact872 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact646 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic28 _ _ _ Shared03.fact562 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact647 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic27 _ _ _ Shared03.fact847 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact648 : ¬(Finite (sp42)) :=
  propLogic27 _ _ _ Shared03.fact840 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact649 : ¬(TopologyByExample.TDSpace (sp40)) :=
  propLogic28 _ _ _ Shared01.fact650 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact650 : ¬(T1Space (sp40)) :=
  propLogic27 _ _ _ Shared03.fact867 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact651 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact848 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact652 : ¬(T2Space (sp40)) :=
  propLogic27 _ _ _ Shared03.fact872 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact653 : TopologyByExample.DSpace (sp40) :=
  propLogic30 _ _ _ Shared03.fact854 Shared01.fact641 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact654 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic28 _ _ _ Shared01.fact655 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact655 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic28 _ _ _ Shared01.fact649 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact656 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic28 _ _ _ Shared01.fact630 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact657 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic28 _ _ _ Shared01.fact647 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact658 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic28 _ _ _ Shared01.fact631 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact659 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic28 _ _ _ Shared01.fact633 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact660 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic30 _ _ _ Shared03.fact837 Shared01.fact639 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact661 : ¬(CompactSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact830 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact662 : LocallyCompactSpace (sp40) :=
  propLogic30 _ _ _ Shared03.fact836 Shared01.fact646 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact663 : PrespectralSpace (sp40) :=
  propLogic30 _ _ _ Shared03.fact834 Shared01.fact638 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact664 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic30 _ _ _ Shared03.fact886 Shared01.fact635 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact665 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact851 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact666 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic27 _ _ _ Shared03.fact847 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact667 : ¬(Finite (sp40)) :=
  propLogic27 _ _ _ Shared03.fact840 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact668 : Countable (sp40) :=
  propLogic30 _ _ _ Shared03.fact857 Shared01.fact640 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact669 : FirstCountableTopology (sp40) :=
  propLogic30 _ _ _ Shared03.fact842 Shared01.fact643 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact670 : SecondCountableTopology (sp40) :=
  propLogic30 _ _ _ Shared03.fact858 Shared01.fact648 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact671 : ¬(BaireSpace (sp40)) :=
  propLogic28 _ _ _ Shared01.fact632 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : T0Space (sp40) :=
  propLogic30 _ _ _ Shared03.fact862 Shared01.fact651 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : TopologyByExample.TDSpace (sp68) :=
  propLogic18 _ _ _ Shared02.fact389 Shared03.fact596 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact674 : ¬(T1Space (sp68)) :=
  propLogic20 _ _ _ Shared03.fact867 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact675 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact617 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact676 : ¬(T2Space (sp68)) :=
  propLogic14 _ _ _ Shared03.fact627 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact677 : TopologyByExample.DSpace (sp68) :=
  propLogic18 _ _ _ Shared03.fact854 Shared03.fact564 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact678 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact565 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact679 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact566 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact680 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic14 _ _ _ Shared03.fact559 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact681 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact597 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact682 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact568 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact683 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact567 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact684 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic18 _ _ _ Shared03.fact837 Shared03.fact584 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact685 : ¬(CompactSpace (sp68)) :=
  propLogic20 _ _ _ Shared03.fact830 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact686 : LocallyCompactSpace (sp68) :=
  propLogic18 _ _ _ Shared03.fact836 Shared03.fact583 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact687 : PrespectralSpace (sp68) :=
  propLogic18 _ _ _ Shared03.fact834 Shared03.fact581 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact688 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic18 _ _ _ Shared03.fact886 Shared02.fact187 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact689 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic20 _ _ _ Shared03.fact851 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact690 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact631 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact691 : ¬(Finite (sp68)) :=
  propLogic14 _ _ _ Shared03.fact590 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact692 : Countable (sp68) :=
  propLogic18 _ _ _ Shared03.fact857 Shared03.fact570 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact693 : FirstCountableTopology (sp68) :=
  propLogic18 _ _ _ Shared03.fact842 Shared03.fact593 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact694 : SecondCountableTopology (sp68) :=
  propLogic18 _ _ _ Shared03.fact858 Shared03.fact592 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact695 : ¬(BaireSpace (sp68)) :=
  propLogic14 _ _ _ Shared03.fact573 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact696 : T0Space (sp68) :=
  propLogic18 _ _ _ Shared03.fact862 Shared03.fact602 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact697 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic27 _ _ _ Shared03.fact877 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact698 : ¬(T1Space (sp29)) :=
  propLogic27 _ _ _ Shared01.fact324 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact699 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic27 _ _ _ Shared01.fact322 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact700 : ¬(T2Space (sp29)) :=
  propLogic27 _ _ _ Shared01.fact325 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact701 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact839 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact702 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact874 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact703 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact860 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact704 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic27 _ _ _ Shared03.fact878 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact705 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic30 _ _ _ Shared01.fact323 Shared03.fact856 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact706 : TopologyByExample.BSpace (sp60) :=
  propLogic70 _ _ _ Shared03.fact833 Shared03.fact165 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact707 : TopologyByExample.BSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact880 fact706 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact708 : TopologyByExample.CSpace (sp60) :=
  propLogic70 _ _ _ Shared03.fact853 Shared03.fact167 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact709 : TopologyByExample.CSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact882 fact708 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact710 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact892 Shared03.fact838 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact711 : ¬(CompactSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact831 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact712 : LocallyCompactSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact891 Shared03.fact850 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact713 : PrespectralSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact889 Shared03.fact835 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact714 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic70 _ _ _ Shared03.fact886 Shared03.fact169 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact715 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic30 _ _ _ Shared03.fact885 fact714 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact716 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact852 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact717 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic27 _ _ _ Shared01.fact327 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact718 : ¬(Finite (sp29)) :=
  propLogic27 _ _ _ Shared02.fact1206 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact719 : Countable (sp60) :=
  propLogic70 _ _ _ Shared03.fact857 Shared03.fact174 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact720 : Countable (sp29) :=
  propLogic30 _ _ _ Shared03.fact894 fact719 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact721 : FirstCountableTopology (sp29) :=
  propLogic30 _ _ _ Shared03.fact898 Shared03.fact843 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact722 : SecondCountableTopology (sp29) :=
  propLogic30 _ _ _ Shared03.fact897 Shared03.fact859 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact723 : ¬(BaireSpace (sp29)) :=
  propLogic28 _ _ _ Shared03.fact827 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact724 : T0Space (sp29) :=
  propLogic30 _ _ _ Shared03.fact876 Shared03.fact863 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact725 : TopologyByExample.TDSpace (sp60) :=
  propLogic70 _ _ _ Shared02.fact389 Shared03.fact184 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact726 : AlexandrovDiscrete (sp60) :=
  propLogic70 _ _ _ Shared03.fact832 Shared03.fact164 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact727 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic16 _ _ fact649 («conditional_rule.open-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition728 : Nonempty (sp40) := by
  have h1518 : Nonempty TopologyByExample.KhalimskyLine := condition487
  let : Nonempty TopologyByExample.KhalimskyLine := h1518
  have h1517 : Nonempty (sp40) := inferInstance
  exact h1517
private theorem fact729 : ¬(T1Space (sp19)) :=
  have _h1519 : Nonempty (sp40) := condition728
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact730 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h1522 : Nonempty (sp40) := condition728
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact731 : ¬(T2Space (sp19)) :=
  have _h1525 : Nonempty (sp40) := condition728
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact732 : TopologyByExample.DSpace (sp19) :=
  propLogic6 _ _ fact653 («conditional_rule.open-extension-d-space» (X := (sp40)))
private theorem fact733 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic16 _ _ fact654 («conditional_rule.open-extension-well-filtered» (X := (sp40)))
private theorem fact734 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic16 _ _ fact655 («conditional_rule.open-extension-sober» (X := (sp40)))
private theorem fact735 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic16 _ _ fact656 («conditional_rule.open-extension-alexandrov» (X := (sp40)))
private theorem fact736 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic16 _ _ fact657 («conditional_rule.open-extension-scott» (X := (sp40)))
private theorem fact737 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic16 _ _ fact658 («conditional_rule.open-extension-b-space» (X := (sp40)))
private theorem fact738 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic16 _ _ fact659 («conditional_rule.open-extension-c-space» (X := (sp40)))
private theorem fact739 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic6 _ _ fact660 («conditional_rule.open-extension-core-compact» (X := (sp40)))
private theorem fact740 : CompactSpace (sp19) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp40)))
private theorem fact741 : LocallyCompactSpace (sp19) :=
  propLogic6 _ _ fact662 («conditional_rule.open-extension-locally-compact» (X := (sp40)))
private theorem fact742 : PrespectralSpace (sp19) :=
  propLogic6 _ _ fact663 («conditional_rule.open-extension-compact-open-basis» (X := (sp40)))
private theorem fact743 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic6 _ _ fact664 («conditional_rule.open-extension-coherent» (X := (sp40)))
private theorem fact744 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic16 _ _ fact665 («conditional_rule.open-extension-noetherian» (X := (sp40)))
private theorem fact745 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h1554 : Nonempty (sp40) := condition728
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact746 : ¬(Finite (sp19)) :=
  propLogic16 _ _ fact667 («conditional_rule.open-extension-finite» (X := (sp40)))
private theorem fact747 : Countable (sp19) :=
  propLogic6 _ _ fact668 («conditional_rule.open-extension-countable» (X := (sp40)))
private theorem fact748 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ fact669 («conditional_rule.open-extension-first-countable» (X := (sp40)))
private theorem fact749 : SecondCountableTopology (sp19) :=
  propLogic6 _ _ fact670 («conditional_rule.open-extension-second-countable» (X := (sp40)))
private theorem fact750 : ¬(BaireSpace (sp19)) :=
  propLogic16 _ _ fact671 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact751 : T0Space (sp19) :=
  propLogic6 _ _ fact672 («conditional_rule.open-extension-t0» (X := (sp40)))
private theorem fact752 : TopologyByExample.TDSpace (sp46) :=
  propLogic6 _ _ fact673 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition753 : Nonempty (sp68) := by
  have h1572 : Nonempty TopologyByExample.KhalimskyLine := condition487
  let : Nonempty TopologyByExample.KhalimskyLine := h1572
  have h1571 : Nonempty (sp68) := inferInstance
  exact h1571
private theorem fact754 : ¬(T1Space (sp46)) :=
  have _h1573 : Nonempty (sp68) := condition753
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact755 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1576 : Nonempty (sp68) := condition753
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact756 : ¬(T2Space (sp46)) :=
  have _h1579 : Nonempty (sp68) := condition753
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact757 : TopologyByExample.DSpace (sp46) :=
  propLogic6 _ _ fact677 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact758 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic16 _ _ fact678 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact759 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic16 _ _ fact679 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact760 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic16 _ _ fact680 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact761 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic16 _ _ fact681 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact762 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic16 _ _ fact682 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact763 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic16 _ _ fact683 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact764 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic6 _ _ fact684 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact765 : CompactSpace (sp46) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact766 : LocallyCompactSpace (sp46) :=
  propLogic6 _ _ fact686 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact767 : PrespectralSpace (sp46) :=
  propLogic6 _ _ fact687 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact768 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic6 _ _ fact688 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact769 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic16 _ _ fact689 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact770 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1608 : Nonempty (sp68) := condition753
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact771 : ¬(Finite (sp46)) :=
  propLogic16 _ _ fact691 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact772 : Countable (sp46) :=
  propLogic6 _ _ fact692 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact773 : FirstCountableTopology (sp46) :=
  propLogic6 _ _ fact693 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact774 : SecondCountableTopology (sp46) :=
  propLogic6 _ _ fact694 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact775 : ¬(BaireSpace (sp46)) :=
  propLogic16 _ _ fact695 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact776 : T0Space (sp46) :=
  propLogic6 _ _ fact696 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact777 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic16 _ _ fact697 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition778 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1626 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1626
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition779 : Nonempty (sp29) := by
  have h1627 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  let : Nonempty TopologyByExample.NatTopScottSpace := h1627
  have h1625 : Nonempty (sp29) := inferInstance
  exact h1625
private theorem fact780 : ¬(T1Space (sp10)) :=
  have _h1628 : Nonempty (sp29) := condition779
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact781 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h1631 : Nonempty (sp29) := condition779
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact782 : ¬(T2Space (sp10)) :=
  have _h1634 : Nonempty (sp29) := condition779
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact783 : ¬(TopologyByExample.DSpace (sp10)) :=
  propLogic16 _ _ fact701 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact784 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic16 _ _ fact702 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact785 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic16 _ _ fact703 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact786 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic16 _ _ fact704 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact787 : TopologyByExample.ScottTopologySpace (sp10) :=
  propLogic6 _ _ fact705 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact788 : TopologyByExample.BSpace (sp10) :=
  propLogic6 _ _ fact707 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact789 : TopologyByExample.CSpace (sp10) :=
  propLogic6 _ _ fact709 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact790 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic6 _ _ fact710 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact791 : CompactSpace (sp10) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact792 : LocallyCompactSpace (sp10) :=
  propLogic6 _ _ fact712 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact793 : PrespectralSpace (sp10) :=
  propLogic6 _ _ fact713 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact794 : TopologyByExample.CoherentSpace (sp10) :=
  propLogic6 _ _ fact715 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact795 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic16 _ _ fact716 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact796 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h1663 : Nonempty (sp29) := condition779
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact797 : ¬(Finite (sp10)) :=
  propLogic16 _ _ fact718 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact798 : Countable (sp10) :=
  propLogic6 _ _ fact720 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact799 : FirstCountableTopology (sp10) :=
  propLogic6 _ _ fact721 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact800 : SecondCountableTopology (sp10) :=
  propLogic6 _ _ fact722 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact801 : ¬(BaireSpace (sp10)) :=
  propLogic16 _ _ fact723 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact802 : T0Space (sp10) :=
  propLogic6 _ _ fact724 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact803 : TopologyByExample.TDSpace (sp33) :=
  propLogic6 _ _ fact725 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition804 : Nonempty (sp60) := by
  have h1681 : Nonempty TopologyByExample.KhalimskyLine := condition487
  let : Nonempty TopologyByExample.KhalimskyLine := h1681
  have h1680 : Nonempty (sp60) := inferInstance
  exact h1680
private theorem fact805 : ¬(T1Space (sp33)) :=
  have _h1682 : Nonempty (sp60) := condition804
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact806 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1685 : Nonempty (sp60) := condition804
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact807 : ¬(T2Space (sp33)) :=
  have _h1688 : Nonempty (sp60) := condition804
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact808 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic16 _ _ Shared03.fact839 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact809 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic16 _ _ Shared03.fact874 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact810 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic16 _ _ Shared03.fact860 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact811 : AlexandrovDiscrete (sp33) :=
  propLogic6 _ _ fact726 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact812 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic6 _ _ Shared03.fact856 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact813 : TopologyByExample.BSpace (sp33) :=
  propLogic6 _ _ fact706 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact814 : TopologyByExample.CSpace (sp33) :=
  propLogic6 _ _ fact708 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact815 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic6 _ _ Shared03.fact838 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact816 : CompactSpace (sp33) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact817 : LocallyCompactSpace (sp33) :=
  propLogic6 _ _ Shared03.fact850 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact818 : PrespectralSpace (sp33) :=
  propLogic6 _ _ Shared03.fact835 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact819 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic6 _ _ fact714 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact820 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic16 _ _ Shared03.fact852 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact821 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1717 : Nonempty (sp60) := condition804
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact822 : ¬(Finite (sp33)) :=
  propLogic16 _ _ Shared03.fact841 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact823 : Countable (sp33) :=
  propLogic6 _ _ fact719 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact824 : FirstCountableTopology (sp33) :=
  propLogic6 _ _ Shared03.fact843 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact825 : SecondCountableTopology (sp33) :=
  propLogic6 _ _ Shared03.fact859 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact826 : ¬(BaireSpace (sp33)) :=
  propLogic16 _ _ Shared03.fact827 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact827 : T0Space (sp33) :=
  propLogic6 _ _ Shared03.fact863 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact828 : TopologyByExample.TDSpace (sp5) :=
  propLogic6 _ _ Shared02.fact1134 («conditional_rule.closed-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition829 : Nonempty (sp70) := by
  have h1735 : Nonempty (sp70) := inferInstance
  exact h1735
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition830 : Nonempty (sp24) := by
  have h1736 : Nonempty (sp70) := condition829
  let : Nonempty (sp70) := h1736
  have h1734 : Nonempty (sp24) := inferInstance
  exact h1734
private theorem fact831 : ¬(T1Space (sp5)) :=
  have _h1737 : Nonempty (sp24) := condition830
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact832 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1740 : Nonempty (sp24) := condition830
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact833 : ¬(T2Space (sp5)) :=
  have _h1743 : Nonempty (sp24) := condition830
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact834 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic16 _ _ Shared02.fact1130 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact835 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic16 _ _ fact31 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact836 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic16 _ _ fact33 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact837 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic15 _ _ fact36 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact838 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic23 _ _ _ fact38 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact839 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic16 _ _ fact49 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact840 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic16 _ _ fact51 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact841 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic6 _ _ Shared02.fact1127 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact842 : ¬(CompactSpace (sp5)) :=
  propLogic16 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact843 : LocallyCompactSpace (sp5) :=
  propLogic6 _ _ fact57 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact844 : ¬(PrespectralSpace (sp5)) :=
  propLogic16 _ _ fact58 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact845 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic16 _ _ fact60 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact846 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic16 _ _ fact65 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact847 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1772 : Nonempty (sp24) := condition830
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact848 : ¬(Finite (sp5)) :=
  propLogic16 _ _ fact69 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact849 : ¬(Countable (sp5)) :=
  propLogic16 _ _ fact74 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact850 : ¬(FirstCountableTopology (sp5)) :=
  propLogic16 _ _ fact79 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact851 : ¬(SecondCountableTopology (sp5)) :=
  propLogic16 _ _ fact82 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact852 : BaireSpace (sp5) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact853 : T0Space (sp5) :=
  propLogic6 _ _ Shared02.fact1137 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact854 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic16 _ _ Shared03.fact1161 («conditional_rule.closed-extension-t-d» (X := (sp21)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition855 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1790 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1790
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition856 : Nonempty (sp21) := by
  have h1791 : Nonempty TopologyByExample.SpecRealSpace := condition855
  let : Nonempty TopologyByExample.SpecRealSpace := h1791
  have h1789 : Nonempty (sp21) := inferInstance
  exact h1789
private theorem fact857 : ¬(T1Space (sp4)) :=
  have _h1792 : Nonempty (sp21) := condition856
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp21)))
private theorem fact858 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1795 : Nonempty (sp21) := condition856
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp21)))
private theorem fact859 : ¬(T2Space (sp4)) :=
  have _h1798 : Nonempty (sp21) := condition856
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp21)))
private theorem fact860 : TopologyByExample.DSpace (sp4) :=
  propLogic6 _ _ Shared03.fact1160 («conditional_rule.closed-extension-d-space» (X := (sp21)))
private theorem fact861 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic16 _ _ fact91 («conditional_rule.closed-extension-well-filtered» (X := (sp21)))
private theorem fact862 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic16 _ _ fact93 («conditional_rule.closed-extension-sober» (X := (sp21)))
private theorem fact863 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic15 _ _ fact95 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp21)))
private theorem fact864 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic23 _ _ _ fact97 («conditional_rule.closed-extension-scott» (X := (sp21)))
private theorem fact865 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic16 _ _ fact99 («conditional_rule.closed-extension-b-space» (X := (sp21)))
private theorem fact866 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic16 _ _ fact101 («conditional_rule.closed-extension-c-space» (X := (sp21)))
private theorem fact867 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic6 _ _ Shared03.fact1155 («conditional_rule.closed-extension-core-compact» (X := (sp21)))
private theorem fact868 : ¬(CompactSpace (sp4)) :=
  propLogic16 _ _ fact103 («conditional_rule.closed-extension-compact» (X := (sp21)))
private theorem fact869 : LocallyCompactSpace (sp4) :=
  propLogic6 _ _ fact105 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact870 : ¬(PrespectralSpace (sp4)) :=
  propLogic16 _ _ fact107 («conditional_rule.closed-extension-compact-open-basis» (X := (sp21)))
private theorem fact871 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic16 _ _ fact109 («conditional_rule.closed-extension-coherent» (X := (sp21)))
private theorem fact872 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic16 _ _ fact111 («conditional_rule.closed-extension-noetherian» (X := (sp21)))
private theorem fact873 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1827 : Nonempty (sp21) := condition856
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp21)))
private theorem fact874 : ¬(Finite (sp4)) :=
  propLogic16 _ _ fact115 («conditional_rule.closed-extension-finite» (X := (sp21)))
private theorem fact875 : ¬(Countable (sp4)) :=
  propLogic16 _ _ fact117 («conditional_rule.closed-extension-countable» (X := (sp21)))
private theorem fact876 : ¬(FirstCountableTopology (sp4)) :=
  propLogic16 _ _ fact119 («conditional_rule.closed-extension-first-countable» (X := (sp21)))
private theorem fact877 : ¬(SecondCountableTopology (sp4)) :=
  propLogic16 _ _ fact121 («conditional_rule.closed-extension-second-countable» (X := (sp21)))
private theorem fact878 : BaireSpace (sp4) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp21)))
private theorem fact879 : T0Space (sp4) :=
  propLogic6 _ _ Shared03.fact1164 («conditional_rule.closed-extension-t0» (X := (sp21)))
private theorem fact880 : ¬(TopologyByExample.TDSpace (sp54)) :=
  have _h1842 : Nonempty (sp71) := condition24
  have _h1843 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic25 _ _ _ Shared03.fact541 («conditional_rule.product-t-d» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact881 : ¬(T1Space (sp54)) :=
  have _h1846 : Nonempty (sp71) := condition24
  have _h1847 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic25 _ _ _ Shared03.fact1165 («conditional_rule.product-t1» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact882 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1850 : Nonempty (sp71) := condition24
  have _h1851 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic57 _ _ _ Shared01.fact308 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact883 : ¬(T2Space (sp54)) :=
  have _h1854 : Nonempty (sp71) := condition24
  have _h1855 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic13 _ _ _ Shared01.fact312 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact884 : TopologyByExample.DSpace (sp54) :=
  propLogic9 _ _ _ Shared03.fact1158 Shared03.fact1156 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact885 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic9 _ _ _ Shared01.fact313 Shared03.fact518 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact886 : TopologyByExample.SoberSpace (sp54) :=
  propLogic9 _ _ _ Shared01.fact310 Shared03.fact517 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact887 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h1864 : Nonempty (sp71) := condition24
  have _h1865 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic13 _ _ _ Shared01.fact289 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact888 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h1868 : Nonempty (sp71) := condition24
  have _h1869 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic31 _ _ _ _ _ Shared01.fact309 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact889 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h1872 : Nonempty (sp71) := condition24
  have _h1873 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic13 _ _ _ Shared01.fact288 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact890 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h1876 : Nonempty (sp71) := condition24
  have _h1877 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic13 _ _ _ Shared01.fact294 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact891 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic9 _ _ _ Shared03.fact1153 Shared03.fact526 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact892 : ¬(CompactSpace (sp54)) :=
  have _h1882 : Nonempty (sp71) := condition24
  have _h1883 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic13 _ _ _ Shared01.fact298 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact893 : LocallyCompactSpace (sp54) :=
  propLogic9 _ _ _ Shared03.fact1152 Shared03.fact516 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact894 : ¬(PrespectralSpace (sp54)) :=
  have _h1888 : Nonempty (sp71) := condition24
  have _h1889 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic13 _ _ _ Shared01.fact287 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact895 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h1892 : Nonempty (sp71) := condition24
  have _h1893 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic54 _ _ _ _ _ Shared01.fact295 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact896 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h1896 : Nonempty (sp71) := condition24
  have _h1897 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic13 _ _ _ Shared01.fact306 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact897 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1900 : Nonempty (sp71) := condition24
  have _h1901 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic13 _ _ _ Shared01.fact314 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact898 : ¬(Finite (sp54)) :=
  have _h1904 : Nonempty (sp71) := condition24
  have _h1905 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic13 _ _ _ Shared01.fact307 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact899 : ¬(Countable (sp54)) :=
  have _h1908 : Nonempty (sp71) := condition24
  have _h1909 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic13 _ _ _ Shared01.fact304 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact900 : ¬(FirstCountableTopology (sp54)) :=
  have _h1912 : Nonempty (sp71) := condition24
  propLogic21 _ _ Shared03.fact507 («conditional_rule.product-first-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact901 : ¬(SecondCountableTopology (sp54)) :=
  have _h1915 : Nonempty (sp71) := condition24
  propLogic21 _ _ Shared03.fact677 («conditional_rule.product-second-countable-second-factor» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact902 : BaireSpace (sp54) :=
  have _h1918 : Nonempty (sp71) := condition24
  have _h1919 : Nonempty TopologyByExample.SpecRealSpace := condition855
  propLogic56 _ _ _ _ _ _ _ Shared01.fact291 Shared03.fact516 Shared03.fact518 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact903 : T0Space (sp54) :=
  propLogic9 _ _ _ Shared03.fact1162 Shared03.fact543 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp71)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact904 : TopologyByExample.TDSpace (sp47) :=
  propLogic9 _ _ _ Shared02.fact404 Shared03.fact206 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition905 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1927 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1927
private theorem fact906 : ¬(T1Space (sp47)) :=
  have _h1926 : Nonempty (sp70) := condition829
  have _h1928 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic25 _ _ _ Shared03.fact207 («conditional_rule.product-t1» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact907 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h1931 : Nonempty (sp70) := condition829
  have _h1932 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic60 _ _ _ Shared03.fact201 («conditional_rule.product-kc-space-factors» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact908 : ¬(T2Space (sp47)) :=
  have _h1935 : Nonempty (sp70) := condition829
  have _h1936 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic25 _ _ _ Shared03.fact208 («conditional_rule.product-t2» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact909 : TopologyByExample.DSpace (sp70) :=
  propLogic5 _ _ Shared02.fact403 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp70)))
private theorem fact910 : TopologyByExample.DSpace (sp47) :=
  propLogic9 _ _ _ fact909 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact911 : TopologyByExample.WellFilteredSpace (sp70) :=
  propLogic50 _ _ _ _ _ _ _ _ _ _ Shared02.fact395 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact912 : TopologyByExample.WellFilteredSpace (sp47) :=
  propLogic9 _ _ _ fact911 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact913 : TopologyByExample.SoberSpace (sp47) :=
  propLogic9 _ _ _ fact54 Shared03.fact204 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact914 : ¬(AlexandrovDiscrete (sp47)) :=
  have _h1949 : Nonempty (sp70) := condition829
  have _h1950 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ fact35 («conditional_rule.product-alexandrov» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  have _h1953 : Nonempty (sp70) := condition829
  have _h1954 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic31 _ _ _ _ _ fact37 («conditional_rule.product-scott-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact916 : ¬(TopologyByExample.BSpace (sp47)) :=
  have _h1957 : Nonempty (sp70) := condition829
  have _h1958 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ fact48 («conditional_rule.product-b-space» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : ¬(TopologyByExample.CSpace (sp47)) :=
  have _h1961 : Nonempty (sp70) := condition829
  have _h1962 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ fact50 («conditional_rule.product-c-space» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact918 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic9 _ _ _ Shared02.fact401 Shared03.fact196 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : CompactSpace (sp70) :=
  propLogic17 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact920 : CompactSpace (sp47) :=
  propLogic9 _ _ _ fact919 Shared03.fact193 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : LocallyCompactSpace (sp47) :=
  propLogic9 _ _ _ fact55 Shared03.fact195 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : ¬(PrespectralSpace (sp47)) :=
  have _h1973 : Nonempty (sp70) := condition829
  have _h1974 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ fact47 («conditional_rule.product-compact-open-basis» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : ¬(TopologyByExample.CoherentSpace (sp47)) :=
  have _h1977 : Nonempty (sp70) := condition829
  have _h1978 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic29 _ _ _ _ _ Shared03.fact192 («conditional_rule.product-coherent-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  have _h1981 : Nonempty (sp70) := condition829
  have _h1982 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ fact64 («conditional_rule.product-noetherian» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h1985 : Nonempty (sp70) := condition829
  have _h1986 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ fact46 («conditional_rule.product-zero-dimensional» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : ¬(Finite (sp47)) :=
  have _h1989 : Nonempty (sp70) := condition829
  have _h1990 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ fact68 («conditional_rule.product-finite» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact927 : ¬(Countable (sp47)) :=
  have _h1993 : Nonempty (sp70) := condition829
  have _h1994 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ fact73 («conditional_rule.product-countable» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : ¬(FirstCountableTopology (sp47)) :=
  have _h1997 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic21 _ _ fact78 («conditional_rule.product-first-countable-first-factor» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : ¬(SecondCountableTopology (sp47)) :=
  have _h2000 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic21 _ _ fact81 («conditional_rule.product-second-countable-first-factor» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic9 _ _ _ Shared02.fact398 Shared02.fact397 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact931 : BaireSpace (sp70) :=
  propLogic43 _ _ fact930 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact932 : BaireSpace (sp47) :=
  have _h2007 : Nonempty (sp70) := condition829
  have _h2008 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic56 _ _ _ _ _ _ _ fact931 Shared03.fact195 Shared03.fact210 («conditional_rule.product-baire-transfers» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : T0Space (sp47) :=
  propLogic9 _ _ _ Shared02.fact406 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp70)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact934 : TopologyByExample.TDSpace (sp58) :=
  propLogic6 _ _ Shared02.fact404 («conditional_rule.open-extension-t-d» (X := (sp70)))
private theorem fact935 : ¬(T1Space (sp58)) :=
  have _h2015 : Nonempty (sp70) := condition829
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact936 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h2018 : Nonempty (sp70) := condition829
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact937 : ¬(T2Space (sp58)) :=
  have _h2021 : Nonempty (sp70) := condition829
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact938 : TopologyByExample.DSpace (sp58) :=
  propLogic6 _ _ fact909 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact939 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic6 _ _ fact911 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact940 : TopologyByExample.SoberSpace (sp58) :=
  propLogic6 _ _ fact54 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact941 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic16 _ _ fact35 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact942 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic16 _ _ fact37 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact943 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic16 _ _ fact48 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact944 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic16 _ _ fact50 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact945 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic6 _ _ Shared02.fact401 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact946 : CompactSpace (sp58) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact947 : LocallyCompactSpace (sp58) :=
  propLogic6 _ _ fact55 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact948 : ¬(PrespectralSpace (sp58)) :=
  propLogic16 _ _ fact47 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact949 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic44 _ _ _ _ _ _ _ _ _ _ Shared02.fact395 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact950 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic6 _ _ fact949 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact951 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic16 _ _ fact64 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact952 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h2052 : Nonempty (sp70) := condition829
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact953 : ¬(Finite (sp58)) :=
  propLogic16 _ _ fact68 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact954 : ¬(Countable (sp58)) :=
  propLogic16 _ _ fact73 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact955 : ¬(FirstCountableTopology (sp58)) :=
  propLogic16 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact956 : ¬(SecondCountableTopology (sp58)) :=
  propLogic16 _ _ fact81 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact957 : BaireSpace (sp58) :=
  propLogic6 _ _ fact931 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact958 : T0Space (sp58) :=
  propLogic6 _ _ Shared02.fact406 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact959 : T2Space (sp70) :=
  propLogic106 _ _ _ Shared02.fact395 Shared02.fact397 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact960 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic16 _ _ Shared02.fact1186 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact961 : ¬(T1Space (sp8)) :=
  have _h2071 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition218
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact962 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h2074 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition218
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact963 : ¬(T2Space (sp8)) :=
  have _h2077 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition218
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact964 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic16 _ _ Shared02.fact1173 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact965 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic16 _ _ Shared02.fact1189 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact966 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic16 _ _ Shared02.fact1185 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact967 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic15 _ _ Shared02.fact1147 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact968 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic23 _ _ _ Shared02.fact1182 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact969 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic16 _ _ Shared02.fact1155 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact970 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic16 _ _ Shared02.fact1159 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact971 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic6 _ _ Shared02.fact1168 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact972 : ¬(CompactSpace (sp8)) :=
  propLogic16 _ _ Shared02.fact1162 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact973 : LocallyCompactSpace (sp8) :=
  propLogic6 _ _ Shared02.fact1178 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact974 : ¬(PrespectralSpace (sp8)) :=
  propLogic16 _ _ Shared02.fact1163 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact975 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic16 _ _ Shared02.fact1160 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact976 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic16 _ _ Shared02.fact1180 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact977 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h2106 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition218
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact978 : ¬(Finite (sp8)) :=
  propLogic16 _ _ Shared02.fact1175 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact979 : ¬(Countable (sp8)) :=
  propLogic16 _ _ Shared02.fact1172 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact980 : FirstCountableTopology (sp8) :=
  propLogic6 _ _ Shared02.fact1177 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact981 : ¬(SecondCountableTopology (sp8)) :=
  propLogic16 _ _ Shared02.fact1184 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact982 : BaireSpace (sp8) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact983 : T0Space (sp8) :=
  propLogic6 _ _ Shared02.fact1188 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact984 : TopologyByExample.TDSpace (sp18) :=
  propLogic6 _ _ fact192 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition985 : Nonempty (sp41) := by
  have h2124 : Nonempty TopologyByExample.LongRay := condition217
  let : Nonempty TopologyByExample.LongRay := h2124
  have h2123 : Nonempty (sp41) := inferInstance
  exact h2123
private theorem fact986 : ¬(T1Space (sp18)) :=
  have _h2125 : Nonempty (sp41) := condition985
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact987 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h2128 : Nonempty (sp41) := condition985
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact988 : ¬(T2Space (sp18)) :=
  have _h2131 : Nonempty (sp41) := condition985
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact989 : TopologyByExample.DSpace (sp18) :=
  propLogic6 _ _ fact196 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact990 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic16 _ _ fact197 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact991 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic16 _ _ fact198 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact992 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic15 _ _ fact199 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact993 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic23 _ _ _ fact200 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact994 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic16 _ _ fact201 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact995 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic16 _ _ fact202 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact996 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic6 _ _ fact203 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact997 : ¬(CompactSpace (sp18)) :=
  propLogic16 _ _ fact204 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact998 : LocallyCompactSpace (sp18) :=
  propLogic6 _ _ fact205 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact999 : ¬(PrespectralSpace (sp18)) :=
  propLogic16 _ _ fact206 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1000 : ¬(TopologyByExample.CoherentSpace (sp18)) :=
  propLogic16 _ _ fact207 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1001 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic16 _ _ fact208 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1002 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h2160 : Nonempty (sp41) := condition985
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1003 : ¬(Finite (sp18)) :=
  propLogic16 _ _ fact210 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1004 : ¬(Countable (sp18)) :=
  propLogic16 _ _ fact211 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1005 : FirstCountableTopology (sp18) :=
  propLogic6 _ _ fact212 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1006 : ¬(SecondCountableTopology (sp18)) :=
  propLogic16 _ _ fact213 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1007 : BaireSpace (sp18) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1008 : T0Space (sp18) :=
  propLogic6 _ _ fact215 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1009 : TopologyByExample.TDSpace (sp55) :=
  propLogic9 _ _ _ Shared03.fact108 Shared03.fact206 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1010 : ¬(T1Space (sp55)) :=
  have _h2177 : Nonempty TopologyByExample.LongRay := condition217
  have _h2178 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic25 _ _ _ Shared03.fact207 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1011 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h2181 : Nonempty TopologyByExample.LongRay := condition217
  have _h2182 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic60 _ _ _ Shared03.fact201 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1012 : ¬(T2Space (sp55)) :=
  have _h2185 : Nonempty TopologyByExample.LongRay := condition217
  have _h2186 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic25 _ _ _ Shared03.fact208 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1013 : TopologyByExample.DSpace (sp55) :=
  propLogic9 _ _ _ Shared03.fact117 Shared03.fact198 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1014 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic9 _ _ _ Shared03.fact125 Shared03.fact210 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1015 : TopologyByExample.SoberSpace (sp55) :=
  propLogic9 _ _ _ Shared03.fact123 Shared03.fact204 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1016 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h2195 : Nonempty TopologyByExample.LongRay := condition217
  have _h2196 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ Shared03.fact95 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1017 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h2199 : Nonempty TopologyByExample.LongRay := condition217
  have _h2200 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic31 _ _ _ _ _ Shared03.fact121 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1018 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h2203 : Nonempty TopologyByExample.LongRay := condition217
  have _h2204 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ Shared03.fact102 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1019 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h2207 : Nonempty TopologyByExample.LongRay := condition217
  have _h2208 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ Shared03.fact109 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1020 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic9 _ _ _ Shared03.fact113 Shared03.fact196 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1021 : ¬(CompactSpace (sp55)) :=
  have _h2213 : Nonempty TopologyByExample.LongRay := condition217
  have _h2214 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ Shared03.fact111 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1022 : LocallyCompactSpace (sp55) :=
  propLogic9 _ _ _ Shared03.fact112 Shared03.fact195 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1023 : ¬(PrespectralSpace (sp55)) :=
  have _h2219 : Nonempty TopologyByExample.LongRay := condition217
  have _h2220 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ Shared03.fact101 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1024 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h2223 : Nonempty TopologyByExample.LongRay := condition217
  have _h2224 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic29 _ _ _ _ _ Shared03.fact192 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1025 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h2227 : Nonempty TopologyByExample.LongRay := condition217
  have _h2228 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ Shared03.fact120 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1026 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2231 : Nonempty TopologyByExample.LongRay := condition217
  have _h2232 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ Shared03.fact100 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1027 : ¬(Finite (sp55)) :=
  have _h2235 : Nonempty TopologyByExample.LongRay := condition217
  have _h2236 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ Shared03.fact118 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1028 : ¬(Countable (sp55)) :=
  have _h2239 : Nonempty TopologyByExample.LongRay := condition217
  have _h2240 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic13 _ _ _ Shared03.fact116 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1029 : FirstCountableTopology (sp55) :=
  propLogic9 _ _ _ Shared03.fact119 Shared03.fact200 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1030 : ¬(SecondCountableTopology (sp55)) :=
  have _h2245 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic21 _ _ Shared03.fact122 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1031 : BaireSpace (sp55) :=
  have _h2248 : Nonempty TopologyByExample.LongRay := condition217
  have _h2249 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition905
  propLogic56 _ _ _ _ _ _ _ Shared03.fact107 Shared03.fact195 Shared03.fact210 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1032 : T0Space (sp55) :=
  propLogic9 _ _ _ Shared03.fact124 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1033 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic51 _ _ fact216 («conditional_rule.closed-extension-t-d» (X := (sp9)))
private theorem fact1034 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic51 _ _ fact222 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1035 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact1034 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact1036 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic51 _ _ fact233 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1037 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact1036 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1038 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp9)))
private theorem fact1039 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp9)) :=
  have _h2268 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition218
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1040 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic21 _ _ fact1039 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp9)))
private theorem fact1041 : ¬(T2Space (sp0)) :=
  propLogic35 _ _ _ fact1038 fact1040 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1042 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic51 _ _ fact223 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1043 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic51 _ _ fact224 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1044 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic21 _ _ fact225 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1045 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact226 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1046 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic51 _ _ fact227 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1047 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic51 _ _ fact228 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1048 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic47 _ _ fact229 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1049 : CompactSpace (sp0) :=
  propLogic47 _ _ fact230 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1050 : LocallyCompactSpace (sp0) :=
  propLogic47 _ _ fact231 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1051 : ¬(PrespectralSpace (sp0)) :=
  propLogic51 _ _ fact232 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1052 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic51 _ _ fact234 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1053 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic35 _ _ _ fact1050 fact1051 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp0)))
private theorem fact1054 : ¬(Finite (sp0)) :=
  propLogic51 _ _ fact236 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1055 : ¬(Countable (sp0)) :=
  propLogic51 _ _ fact237 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1056 : FirstCountableTopology (sp0) :=
  propLogic47 _ _ fact238 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1057 : ¬(SecondCountableTopology (sp0)) :=
  propLogic51 _ _ fact239 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1058 : BaireSpace (sp0) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1059 : T0Space (sp0) :=
  propLogic47 _ _ fact241 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1060 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic16 _ _ fact242 («conditional_rule.closed-extension-t-d» (X := (sp64)))
private theorem fact1061 : ¬(T1Space (sp37)) :=
  have _h2311 : Nonempty (sp64) := condition339
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp64)))
private theorem fact1062 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h2314 : Nonempty (sp64) := condition339
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp64)))
private theorem fact1063 : ¬(T2Space (sp37)) :=
  have _h2317 : Nonempty (sp64) := condition339
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp64)))
private theorem fact1064 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic16 _ _ fact246 («conditional_rule.closed-extension-d-space» (X := (sp64)))
private theorem fact1065 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic16 _ _ fact247 («conditional_rule.closed-extension-well-filtered» (X := (sp64)))
private theorem fact1066 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic16 _ _ fact248 («conditional_rule.closed-extension-sober» (X := (sp64)))
private theorem fact1067 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic15 _ _ fact249 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp64)))
private theorem fact1068 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic23 _ _ _ fact250 («conditional_rule.closed-extension-scott» (X := (sp64)))
private theorem fact1069 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic16 _ _ fact251 («conditional_rule.closed-extension-b-space» (X := (sp64)))
private theorem fact1070 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic16 _ _ fact252 («conditional_rule.closed-extension-c-space» (X := (sp64)))
private theorem fact1071 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic6 _ _ fact253 («conditional_rule.closed-extension-core-compact» (X := (sp64)))
private theorem fact1072 : ¬(CompactSpace (sp37)) :=
  propLogic16 _ _ fact254 («conditional_rule.closed-extension-compact» (X := (sp64)))
private theorem fact1073 : LocallyCompactSpace (sp37) :=
  propLogic6 _ _ fact255 («conditional_rule.closed-extension-locally-compact» (X := (sp64)))
private theorem fact1074 : ¬(PrespectralSpace (sp37)) :=
  propLogic16 _ _ fact256 («conditional_rule.closed-extension-compact-open-basis» (X := (sp64)))
private theorem fact1075 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic6 _ _ fact257 («conditional_rule.closed-extension-coherent» (X := (sp64)))
private theorem fact1076 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic16 _ _ fact258 («conditional_rule.closed-extension-noetherian» (X := (sp64)))
private theorem fact1077 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h2346 : Nonempty (sp64) := condition339
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp64)))
private theorem fact1078 : ¬(Finite (sp37)) :=
  propLogic16 _ _ fact260 («conditional_rule.closed-extension-finite» (X := (sp64)))
private theorem fact1079 : ¬(Countable (sp37)) :=
  propLogic16 _ _ fact261 («conditional_rule.closed-extension-countable» (X := (sp64)))
private theorem fact1080 : FirstCountableTopology (sp37) :=
  propLogic6 _ _ fact262 («conditional_rule.closed-extension-first-countable» (X := (sp64)))
private theorem fact1081 : ¬(SecondCountableTopology (sp37)) :=
  propLogic16 _ _ fact263 («conditional_rule.closed-extension-second-countable» (X := (sp64)))
private theorem fact1082 : BaireSpace (sp37) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp64)))
private theorem fact1083 : T0Space (sp37) :=
  propLogic6 _ _ fact265 («conditional_rule.closed-extension-t0» (X := (sp64)))
private theorem fact1084 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic16 _ _ fact266 («conditional_rule.closed-extension-t-d» (X := (sp44)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1085 : Nonempty (sp44) := by
  have h2364 : Nonempty TopologyByExample.LongRay := condition217
  let : Nonempty TopologyByExample.LongRay := h2364
  have h2363 : Nonempty (sp44) := inferInstance
  exact h2363
private theorem fact1086 : ¬(T1Space (sp22)) :=
  have _h2365 : Nonempty (sp44) := condition1085
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp44)))
private theorem fact1087 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h2368 : Nonempty (sp44) := condition1085
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp44)))
private theorem fact1088 : ¬(T2Space (sp22)) :=
  have _h2371 : Nonempty (sp44) := condition1085
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp44)))
private theorem fact1089 : TopologyByExample.DSpace (sp22) :=
  propLogic6 _ _ fact270 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1090 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic16 _ _ fact271 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1091 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic16 _ _ fact272 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1092 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic15 _ _ fact273 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1093 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic23 _ _ _ fact274 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1094 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic16 _ _ fact275 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1095 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic16 _ _ fact276 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1096 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic6 _ _ fact277 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1097 : ¬(CompactSpace (sp22)) :=
  propLogic16 _ _ fact278 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1098 : LocallyCompactSpace (sp22) :=
  propLogic6 _ _ fact279 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1099 : ¬(PrespectralSpace (sp22)) :=
  propLogic16 _ _ fact280 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1100 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic6 _ _ fact281 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1101 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic16 _ _ fact282 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1102 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h2400 : Nonempty (sp44) := condition1085
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp44)))
private theorem fact1103 : ¬(Finite (sp22)) :=
  propLogic16 _ _ fact284 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1104 : ¬(Countable (sp22)) :=
  propLogic16 _ _ fact285 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1105 : FirstCountableTopology (sp22) :=
  propLogic6 _ _ fact286 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1106 : ¬(SecondCountableTopology (sp22)) :=
  propLogic16 _ _ fact287 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1107 : BaireSpace (sp22) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1108 : T0Space (sp22) :=
  propLogic6 _ _ fact289 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1109 : TopologyByExample.TDSpace (sp48) :=
  propLogic6 _ _ fact314 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1110 : ¬(T1Space (sp48)) :=
  have _h2417 : Nonempty (sp69) := condition364
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1111 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2420 : Nonempty (sp69) := condition364
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1112 : ¬(T2Space (sp48)) :=
  have _h2423 : Nonempty (sp69) := condition364
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1113 : TopologyByExample.DSpace (sp48) :=
  propLogic6 _ _ fact318 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1114 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic16 _ _ fact319 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1115 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic16 _ _ fact320 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1116 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic15 _ _ fact321 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1117 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic23 _ _ _ fact322 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1118 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic16 _ _ fact323 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1119 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic16 _ _ fact324 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1120 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic6 _ _ fact325 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1121 : ¬(CompactSpace (sp48)) :=
  propLogic16 _ _ fact326 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1122 : LocallyCompactSpace (sp48) :=
  propLogic6 _ _ fact327 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1123 : ¬(PrespectralSpace (sp48)) :=
  propLogic16 _ _ fact328 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1124 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic6 _ _ fact329 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1125 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic16 _ _ fact330 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1126 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2452 : Nonempty (sp69) := condition364
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1127 : ¬(Finite (sp48)) :=
  propLogic16 _ _ fact332 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1128 : ¬(Countable (sp48)) :=
  propLogic16 _ _ fact333 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1129 : FirstCountableTopology (sp48) :=
  propLogic6 _ _ fact334 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1130 : ¬(SecondCountableTopology (sp48)) :=
  propLogic16 _ _ fact335 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1131 : BaireSpace (sp48) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1132 : T0Space (sp48) :=
  propLogic6 _ _ fact337 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1133 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic25 _ _ _ Shared03.fact877 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1134 : ¬(T1Space (sp61)) :=
  propLogic25 _ _ _ Shared01.fact324 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1135 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic25 _ _ _ Shared01.fact322 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1136 : ¬(T2Space (sp61)) :=
  propLogic25 _ _ _ Shared01.fact325 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1137 : TopologyByExample.DSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact117 Shared01.fact315 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1138 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact125 Shared01.fact317 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1139 : TopologyByExample.SoberSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact123 Shared01.fact316 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1140 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic13 _ _ _ Shared03.fact95 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1141 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact121 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1142 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact102 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1143 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact109 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1144 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact113 Shared03.fact892 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1145 : ¬(CompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact111 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1146 : LocallyCompactSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact112 Shared03.fact891 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1147 : ¬(PrespectralSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact101 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1148 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact110 Shared03.fact885 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1149 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact120 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1150 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic13 _ _ _ Shared03.fact100 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1151 : ¬(Finite (sp61)) :=
  propLogic13 _ _ _ Shared03.fact118 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1152 : ¬(Countable (sp61)) :=
  propLogic13 _ _ _ Shared03.fact116 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1153 : FirstCountableTopology (sp61) :=
  propLogic70 _ _ _ Shared03.fact119 Shared03.fact898 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1154 : ¬(SecondCountableTopology (sp61)) :=
  propLogic13 _ _ _ Shared03.fact122 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1155 : BaireSpace (sp61) :=
  propLogic70 _ _ _ Shared03.fact107 Shared01.fact318 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1156 : T0Space (sp61) :=
  propLogic70 _ _ _ Shared03.fact124 Shared03.fact876 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1157 : TopologyByExample.TDSpace (sp66) :=
  propLogic47 _ _ Shared03.fact108 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1158 : ¬(T1Space (sp66)) :=
  have _h2517 : Nonempty TopologyByExample.LongRay := condition217
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1159 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2520 : Nonempty TopologyByExample.LongRay := condition217
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1160 : ¬(T2Space (sp66)) :=
  have _h2523 : Nonempty TopologyByExample.LongRay := condition217
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1161 : TopologyByExample.DSpace (sp66) :=
  propLogic47 _ _ Shared03.fact117 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1162 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic47 _ _ Shared03.fact125 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1163 : TopologyByExample.SoberSpace (sp66) :=
  propLogic47 _ _ Shared03.fact123 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1164 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic21 _ _ Shared03.fact95 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1165 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic98 _ _ _ Shared03.fact121 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1166 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic51 _ _ Shared03.fact102 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1167 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic51 _ _ Shared03.fact109 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1168 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic47 _ _ Shared03.fact113 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1169 : ¬(CompactSpace (sp66)) :=
  propLogic51 _ _ Shared03.fact111 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1170 : LocallyCompactSpace (sp66) :=
  propLogic47 _ _ Shared03.fact112 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1171 : ¬(PrespectralSpace (sp66)) :=
  propLogic51 _ _ Shared03.fact101 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1172 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic47 _ _ Shared03.fact110 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1173 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic51 _ _ Shared03.fact120 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1174 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2552 : Nonempty TopologyByExample.LongRay := condition217
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1175 : ¬(Finite (sp66)) :=
  propLogic51 _ _ Shared03.fact118 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1176 : ¬(Countable (sp66)) :=
  propLogic51 _ _ Shared03.fact116 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1177 : FirstCountableTopology (sp66) :=
  propLogic47 _ _ Shared03.fact119 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1178 : ¬(SecondCountableTopology (sp66)) :=
  propLogic51 _ _ Shared03.fact122 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1179 : BaireSpace (sp66) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1180 : T0Space (sp66) :=
  propLogic47 _ _ Shared03.fact124 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1181 : TopologyByExample.TDSpace (sp67) :=
  propLogic6 _ _ Shared03.fact108 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1182 : ¬(T1Space (sp67)) :=
  have _h2569 : Nonempty TopologyByExample.LongRay := condition217
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1183 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h2572 : Nonempty TopologyByExample.LongRay := condition217
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1184 : ¬(T2Space (sp67)) :=
  have _h2575 : Nonempty TopologyByExample.LongRay := condition217
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1185 : TopologyByExample.DSpace (sp67) :=
  propLogic6 _ _ Shared03.fact117 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1186 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic6 _ _ Shared03.fact125 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1187 : TopologyByExample.SoberSpace (sp67) :=
  propLogic6 _ _ Shared03.fact123 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1188 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic16 _ _ Shared03.fact95 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1189 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic16 _ _ Shared03.fact121 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1190 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic16 _ _ Shared03.fact102 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1191 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic16 _ _ Shared03.fact109 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1192 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic6 _ _ Shared03.fact113 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1193 : CompactSpace (sp67) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1194 : LocallyCompactSpace (sp67) :=
  propLogic6 _ _ Shared03.fact112 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1195 : ¬(PrespectralSpace (sp67)) :=
  propLogic16 _ _ Shared03.fact101 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1196 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic6 _ _ Shared03.fact110 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1197 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic16 _ _ Shared03.fact120 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1198 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h2604 : Nonempty TopologyByExample.LongRay := condition217
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1199 : ¬(Finite (sp67)) :=
  propLogic16 _ _ Shared03.fact118 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1200 : ¬(Countable (sp67)) :=
  propLogic16 _ _ Shared03.fact116 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1201 : FirstCountableTopology (sp67) :=
  propLogic6 _ _ Shared03.fact119 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1202 : ¬(SecondCountableTopology (sp67)) :=
  propLogic16 _ _ Shared03.fact122 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1203 : BaireSpace (sp67) :=
  propLogic6 _ _ Shared03.fact107 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1204 : T0Space (sp67) :=
  propLogic6 _ _ Shared03.fact124 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1205 : TopologyByExample.TDSpace (sp26) :=
  propLogic18 _ _ _ Shared00.fact423 Shared01.fact826 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1206 : ¬(T1Space (sp26)) :=
  propLogic14 _ _ _ Shared01.fact829 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1207 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact816 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1208 : ¬(T2Space (sp26)) :=
  propLogic14 _ _ _ Shared01.fact831 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1209 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact811 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1210 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact832 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1211 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact823 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1212 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic20 _ _ _ Shared00.fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1213 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic20 _ _ _ Shared00.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1214 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic20 _ _ _ Shared00.fact402 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1215 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic20 _ _ _ Shared00.fact401 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1216 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic20 _ _ _ Shared00.fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1217 : ¬(CompactSpace (sp26)) :=
  propLogic20 _ _ _ Shared00.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1218 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic20 _ _ _ Shared00.fact400 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1219 : ¬(PrespectralSpace (sp26)) :=
  propLogic20 _ _ _ Shared00.fact409 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1220 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact809 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1221 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic20 _ _ _ Shared00.fact422 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1222 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic20 _ _ _ Shared00.fact427 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1223 : ¬(Finite (sp26)) :=
  propLogic20 _ _ _ Shared00.fact419 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1224 : ¬(Countable (sp26)) :=
  propLogic20 _ _ _ Shared00.fact416 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1225 : FirstCountableTopology (sp26) :=
  propLogic18 _ _ _ Shared00.fact421 Shared01.fact814 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1226 : SecondCountableTopology (sp26) :=
  propLogic18 _ _ _ Shared00.fact420 Shared01.fact819 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1227 : BaireSpace (sp26) :=
  propLogic18 _ _ _ Shared00.fact403 Shared01.fact808 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1228 : T0Space (sp26) :=
  propLogic18 _ _ _ Shared00.fact425 Shared01.fact827 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1229 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic14 _ _ _ Shared01.fact889 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1230 : ¬(T1Space (sp34)) :=
  propLogic14 _ _ _ Shared01.fact892 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1231 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic14 _ _ _ Shared01.fact880 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1232 : ¬(T2Space (sp34)) :=
  propLogic14 _ _ _ Shared01.fact893 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1233 : TopologyByExample.DSpace (sp34) :=
  propLogic18 _ _ _ Shared00.fact417 Shared01.fact875 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1234 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic18 _ _ _ Shared00.fact426 Shared01.fact895 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1235 : TopologyByExample.SoberSpace (sp34) :=
  propLogic18 _ _ _ Shared00.fact412 Shared01.fact888 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1236 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic20 _ _ _ Shared00.fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1237 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic20 _ _ _ Shared00.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1238 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic20 _ _ _ Shared00.fact402 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1239 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic20 _ _ _ Shared00.fact401 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1240 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic20 _ _ _ Shared00.fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1241 : ¬(CompactSpace (sp34)) :=
  propLogic20 _ _ _ Shared00.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1242 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic20 _ _ _ Shared00.fact400 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1243 : ¬(PrespectralSpace (sp34)) :=
  propLogic20 _ _ _ Shared00.fact409 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1244 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic14 _ _ _ Shared01.fact862 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1245 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic20 _ _ _ Shared00.fact422 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1246 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic20 _ _ _ Shared00.fact427 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1247 : ¬(Finite (sp34)) :=
  propLogic20 _ _ _ Shared00.fact419 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1248 : ¬(Countable (sp34)) :=
  propLogic20 _ _ _ Shared00.fact416 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1249 : FirstCountableTopology (sp34) :=
  propLogic18 _ _ _ Shared00.fact421 Shared01.fact879 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1250 : SecondCountableTopology (sp34) :=
  propLogic18 _ _ _ Shared00.fact420 Shared01.fact886 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1251 : BaireSpace (sp34) :=
  propLogic18 _ _ _ Shared00.fact403 Shared01.fact855 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1252 : T0Space (sp34) :=
  propLogic18 _ _ _ Shared00.fact425 Shared01.fact891 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1253 : TopologyByExample.TDSpace (sp7) :=
  propLogic6 _ _ fact1205 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1254 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2719 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2719
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1255 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2720 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1254
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2720
  have h2721 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2721
  have h2718 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2718
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1256 : Nonempty (sp26) := by
  have h2722 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1255
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2722
  have h2717 : Nonempty (sp26) := inferInstance
  exact h2717
private theorem fact1257 : ¬(T1Space (sp7)) :=
  have _h2723 : Nonempty (sp26) := condition1256
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1258 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2726 : Nonempty (sp26) := condition1256
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1259 : ¬(T2Space (sp7)) :=
  have _h2729 : Nonempty (sp26) := condition1256
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1260 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic16 _ _ fact1209 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1261 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic16 _ _ fact1210 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1262 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic16 _ _ fact1211 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1263 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic16 _ _ fact1212 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1264 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic16 _ _ fact1213 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1265 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic16 _ _ fact1214 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1266 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic16 _ _ fact1215 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1267 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic16 _ _ fact1216 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1268 : CompactSpace (sp7) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1269 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic16 _ _ fact1218 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1270 : ¬(PrespectralSpace (sp7)) :=
  propLogic16 _ _ fact1219 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1271 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic16 _ _ fact1220 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1272 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic16 _ _ fact1221 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1273 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2758 : Nonempty (sp26) := condition1256
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1274 : ¬(Finite (sp7)) :=
  propLogic16 _ _ fact1223 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1275 : ¬(Countable (sp7)) :=
  propLogic16 _ _ fact1224 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1276 : FirstCountableTopology (sp7) :=
  propLogic6 _ _ fact1225 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1277 : SecondCountableTopology (sp7) :=
  propLogic6 _ _ fact1226 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1278 : BaireSpace (sp7) :=
  propLogic6 _ _ fact1227 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1279 : T0Space (sp7) :=
  propLogic6 _ _ fact1228 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1280 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic16 _ _ fact1229 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1281 : Nonempty TopologyByExample.Telophase := by
  have h2777 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2777
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1282 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2778 : Nonempty TopologyByExample.Telophase := condition1281
  let : Nonempty TopologyByExample.Telophase := h2778
  have h2779 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  let : Nonempty TopologyByExample.NatTopScottSpace := h2779
  have h2776 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2776
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1283 : Nonempty (sp34) := by
  have h2780 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1282
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2780
  have h2775 : Nonempty (sp34) := inferInstance
  exact h2775
private theorem fact1284 : ¬(T1Space (sp15)) :=
  have _h2781 : Nonempty (sp34) := condition1283
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact1285 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h2784 : Nonempty (sp34) := condition1283
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact1286 : ¬(T2Space (sp15)) :=
  have _h2787 : Nonempty (sp34) := condition1283
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact1287 : TopologyByExample.DSpace (sp15) :=
  propLogic6 _ _ fact1233 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact1288 : TopologyByExample.WellFilteredSpace (sp15) :=
  propLogic6 _ _ fact1234 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact1289 : TopologyByExample.SoberSpace (sp15) :=
  propLogic6 _ _ fact1235 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact1290 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic16 _ _ fact1236 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact1291 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic16 _ _ fact1237 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact1292 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic16 _ _ fact1238 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact1293 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic16 _ _ fact1239 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact1294 : ¬(TopologyByExample.CoreCompactSpace (sp15)) :=
  propLogic16 _ _ fact1240 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact1295 : CompactSpace (sp15) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact1296 : ¬(LocallyCompactSpace (sp15)) :=
  propLogic16 _ _ fact1242 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact1297 : ¬(PrespectralSpace (sp15)) :=
  propLogic16 _ _ fact1243 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact1298 : ¬(TopologyByExample.CoherentSpace (sp15)) :=
  propLogic16 _ _ fact1244 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact1299 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic16 _ _ fact1245 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact1300 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h2816 : Nonempty (sp34) := condition1283
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1301 : ¬(Finite (sp15)) :=
  propLogic16 _ _ fact1247 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact1302 : ¬(Countable (sp15)) :=
  propLogic16 _ _ fact1248 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact1303 : FirstCountableTopology (sp15) :=
  propLogic6 _ _ fact1249 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact1304 : SecondCountableTopology (sp15) :=
  propLogic6 _ _ fact1250 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact1305 : BaireSpace (sp15) :=
  propLogic6 _ _ fact1251 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact1306 : T0Space (sp15) :=
  propLogic6 _ _ fact1252 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact1307 : TopologyByExample.TDSpace (sp28) :=
  propLogic6 _ _ Shared02.fact1133 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1308 : Nonempty (sp53) := by
  have h2834 : Nonempty (sp71) := condition24
  let : Nonempty (sp71) := h2834
  have h2835 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h2835
  have h2833 : Nonempty (sp53) := inferInstance
  exact h2833
private theorem fact1309 : ¬(T1Space (sp28)) :=
  have _h2836 : Nonempty (sp53) := condition1308
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1310 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2839 : Nonempty (sp53) := condition1308
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1311 : ¬(T2Space (sp28)) :=
  have _h2842 : Nonempty (sp53) := condition1308
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1312 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic16 _ _ Shared02.fact1129 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1313 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic16 _ _ fact30 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1314 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic16 _ _ fact32 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1315 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic15 _ _ fact388 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1316 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic23 _ _ _ fact389 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1317 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic16 _ _ fact390 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1318 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic16 _ _ fact391 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1319 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic6 _ _ Shared02.fact1126 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1320 : ¬(CompactSpace (sp28)) :=
  propLogic16 _ _ fact52 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1321 : LocallyCompactSpace (sp28) :=
  propLogic6 _ _ fact56 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1322 : ¬(PrespectralSpace (sp28)) :=
  propLogic16 _ _ fact392 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1323 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic16 _ _ fact59 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1324 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic16 _ _ fact393 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1325 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2871 : Nonempty (sp53) := condition1308
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1326 : ¬(Finite (sp28)) :=
  propLogic16 _ _ fact395 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1327 : ¬(Countable (sp28)) :=
  propLogic16 _ _ fact396 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1328 : FirstCountableTopology (sp28) :=
  propLogic6 _ _ fact398 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1329 : SecondCountableTopology (sp28) :=
  propLogic6 _ _ fact400 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1330 : BaireSpace (sp28) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1331 : T0Space (sp28) :=
  propLogic6 _ _ Shared02.fact1136 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1332 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic16 _ _ fact401 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1333 : Nonempty (sp32) := by
  have h2889 : Nonempty (sp71) := condition24
  let : Nonempty (sp71) := h2889
  have h2888 : Nonempty (sp32) := inferInstance
  exact h2888
private theorem fact1334 : ¬(T1Space (sp12)) :=
  have _h2890 : Nonempty (sp32) := condition1333
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1335 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2893 : Nonempty (sp32) := condition1333
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1336 : ¬(T2Space (sp12)) :=
  have _h2896 : Nonempty (sp32) := condition1333
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1337 : TopologyByExample.DSpace (sp12) :=
  propLogic6 _ _ fact405 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1338 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic16 _ _ fact406 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1339 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic16 _ _ fact407 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1340 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic15 _ _ fact408 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1341 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic23 _ _ _ fact409 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1342 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic16 _ _ fact410 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1343 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic16 _ _ fact411 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1344 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic6 _ _ fact412 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1345 : ¬(CompactSpace (sp12)) :=
  propLogic16 _ _ fact413 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1346 : LocallyCompactSpace (sp12) :=
  propLogic6 _ _ fact414 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1347 : ¬(PrespectralSpace (sp12)) :=
  propLogic16 _ _ fact415 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1348 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic16 _ _ fact416 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1349 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic16 _ _ fact417 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1350 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2925 : Nonempty (sp32) := condition1333
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1351 : ¬(Finite (sp12)) :=
  propLogic16 _ _ fact419 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1352 : ¬(Countable (sp12)) :=
  propLogic16 _ _ fact420 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1353 : FirstCountableTopology (sp12) :=
  propLogic6 _ _ fact421 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1354 : SecondCountableTopology (sp12) :=
  propLogic6 _ _ fact422 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1355 : BaireSpace (sp12) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1356 : T0Space (sp12) :=
  propLogic6 _ _ fact424 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1357 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h2940 : Nonempty (sp71) := condition24
  have _h2941 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic25 _ _ _ Shared03.fact877 («conditional_rule.product-t-d» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1358 : ¬(T1Space (sp51)) :=
  have _h2944 : Nonempty (sp71) := condition24
  have _h2945 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic25 _ _ _ Shared01.fact324 («conditional_rule.product-t1» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1359 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2948 : Nonempty (sp71) := condition24
  have _h2949 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic57 _ _ _ Shared01.fact308 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1360 : ¬(T2Space (sp51)) :=
  have _h2952 : Nonempty (sp71) := condition24
  have _h2953 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic13 _ _ _ Shared01.fact312 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1361 : TopologyByExample.DSpace (sp51) :=
  propLogic9 _ _ _ Shared03.fact1158 Shared01.fact315 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1362 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic9 _ _ _ Shared01.fact313 Shared01.fact317 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1363 : TopologyByExample.SoberSpace (sp51) :=
  propLogic9 _ _ _ Shared01.fact310 Shared01.fact316 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1364 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h2962 : Nonempty (sp71) := condition24
  have _h2963 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic13 _ _ _ Shared01.fact289 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1365 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h2966 : Nonempty (sp71) := condition24
  have _h2967 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic31 _ _ _ _ _ Shared01.fact309 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1366 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h2970 : Nonempty (sp71) := condition24
  have _h2971 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic13 _ _ _ Shared01.fact288 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1367 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h2974 : Nonempty (sp71) := condition24
  have _h2975 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic13 _ _ _ Shared01.fact294 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1368 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic9 _ _ _ Shared03.fact1153 Shared03.fact892 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1369 : ¬(CompactSpace (sp51)) :=
  have _h2980 : Nonempty (sp71) := condition24
  have _h2981 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic13 _ _ _ Shared01.fact298 («conditional_rule.product-compact» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1370 : LocallyCompactSpace (sp51) :=
  propLogic9 _ _ _ Shared03.fact1152 Shared03.fact891 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1371 : ¬(PrespectralSpace (sp51)) :=
  have _h2986 : Nonempty (sp71) := condition24
  have _h2987 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic13 _ _ _ Shared01.fact287 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1372 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h2990 : Nonempty (sp71) := condition24
  have _h2991 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic54 _ _ _ _ _ Shared01.fact295 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1373 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h2994 : Nonempty (sp71) := condition24
  have _h2995 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic13 _ _ _ Shared01.fact306 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1374 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h2998 : Nonempty (sp71) := condition24
  have _h2999 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic13 _ _ _ Shared01.fact314 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1375 : ¬(Finite (sp51)) :=
  have _h3002 : Nonempty (sp71) := condition24
  have _h3003 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic13 _ _ _ Shared01.fact307 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1376 : ¬(Countable (sp51)) :=
  have _h3006 : Nonempty (sp71) := condition24
  have _h3007 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic13 _ _ _ Shared01.fact304 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1377 : FirstCountableTopology (sp51) :=
  propLogic9 _ _ _ fact397 Shared03.fact898 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1378 : SecondCountableTopology (sp51) :=
  propLogic9 _ _ _ fact399 Shared03.fact897 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1379 : BaireSpace (sp51) :=
  have _h3014 : Nonempty (sp71) := condition24
  have _h3015 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  propLogic56 _ _ _ _ _ _ _ Shared01.fact291 Shared03.fact891 Shared01.fact317 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1380 : T0Space (sp51) :=
  propLogic9 _ _ _ Shared03.fact1162 Shared03.fact876 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp71)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1381 : TopologyByExample.TDSpace (sp56) :=
  propLogic47 _ _ Shared02.fact1132 («conditional_rule.closed-extension-t-d» (X := (sp71)))
private theorem fact1382 : ¬(T1Space (sp56)) :=
  have _h3022 : Nonempty (sp71) := condition24
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp71)))
private theorem fact1383 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h3025 : Nonempty (sp71) := condition24
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp71)))
private theorem fact1384 : ¬(T2Space (sp56)) :=
  have _h3028 : Nonempty (sp71) := condition24
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp71)))
private theorem fact1385 : TopologyByExample.DSpace (sp56) :=
  propLogic47 _ _ Shared03.fact1158 («conditional_rule.closed-extension-d-space» (X := (sp71)))
private theorem fact1386 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic47 _ _ Shared01.fact313 («conditional_rule.closed-extension-well-filtered» (X := (sp71)))
private theorem fact1387 : TopologyByExample.SoberSpace (sp56) :=
  propLogic47 _ _ Shared01.fact310 («conditional_rule.closed-extension-sober» (X := (sp71)))
private theorem fact1388 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic21 _ _ Shared01.fact289 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp71)))
private theorem fact1389 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic98 _ _ _ Shared01.fact309 («conditional_rule.closed-extension-scott» (X := (sp71)))
private theorem fact1390 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic51 _ _ Shared01.fact288 («conditional_rule.closed-extension-b-space» (X := (sp71)))
private theorem fact1391 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic51 _ _ Shared01.fact294 («conditional_rule.closed-extension-c-space» (X := (sp71)))
private theorem fact1392 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic47 _ _ Shared03.fact1153 («conditional_rule.closed-extension-core-compact» (X := (sp71)))
private theorem fact1393 : ¬(CompactSpace (sp56)) :=
  propLogic51 _ _ Shared01.fact298 («conditional_rule.closed-extension-compact» (X := (sp71)))
private theorem fact1394 : LocallyCompactSpace (sp56) :=
  propLogic47 _ _ Shared03.fact1152 («conditional_rule.closed-extension-locally-compact» (X := (sp71)))
private theorem fact1395 : ¬(PrespectralSpace (sp56)) :=
  propLogic51 _ _ Shared01.fact287 («conditional_rule.closed-extension-compact-open-basis» (X := (sp71)))
private theorem fact1396 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic51 _ _ Shared01.fact295 («conditional_rule.closed-extension-coherent» (X := (sp71)))
private theorem fact1397 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic51 _ _ Shared01.fact306 («conditional_rule.closed-extension-noetherian» (X := (sp71)))
private theorem fact1398 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h3057 : Nonempty (sp71) := condition24
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact1399 : ¬(Finite (sp56)) :=
  propLogic51 _ _ Shared01.fact307 («conditional_rule.closed-extension-finite» (X := (sp71)))
private theorem fact1400 : ¬(Countable (sp56)) :=
  propLogic51 _ _ Shared01.fact304 («conditional_rule.closed-extension-countable» (X := (sp71)))
private theorem fact1401 : FirstCountableTopology (sp56) :=
  propLogic47 _ _ fact397 («conditional_rule.closed-extension-first-countable» (X := (sp71)))
private theorem fact1402 : SecondCountableTopology (sp56) :=
  propLogic47 _ _ fact399 («conditional_rule.closed-extension-second-countable» (X := (sp71)))
private theorem fact1403 : BaireSpace (sp56) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp71)))
private theorem fact1404 : T0Space (sp56) :=
  propLogic47 _ _ Shared03.fact1162 («conditional_rule.closed-extension-t0» (X := (sp71)))
private theorem fact1405 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic16 _ _ fact473 («conditional_rule.closed-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1406 : Nonempty (CofiniteTopology ℕ) := by
  have h3077 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3077
  have h3076 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3077
    exact (inferInstance))
  exact h3076
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1407 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3078 : Nonempty (CofiniteTopology ℕ) := condition1406
  let : Nonempty (CofiniteTopology ℕ) := h3078
  have h3079 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  let : Nonempty TopologyByExample.NatTopScottSpace := h3079
  have h3075 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3075
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1408 : Nonempty (sp11) := by
  have h3080 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1407
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3080
  have h3074 : Nonempty (sp11) := inferInstance
  exact h3074
private theorem fact1409 : ¬(T1Space (sp1)) :=
  have _h3081 : Nonempty (sp11) := condition1408
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp11)))
private theorem fact1410 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3084 : Nonempty (sp11) := condition1408
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp11)))
private theorem fact1411 : ¬(T2Space (sp1)) :=
  have _h3087 : Nonempty (sp11) := condition1408
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp11)))
private theorem fact1412 : TopologyByExample.DSpace (sp1) :=
  propLogic6 _ _ fact478 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1413 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic16 _ _ fact479 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1414 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic16 _ _ fact480 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1415 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic15 _ _ fact481 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1416 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic23 _ _ _ fact482 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1417 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic16 _ _ fact483 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1418 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic16 _ _ fact484 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1419 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic6 _ _ fact486 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1420 : ¬(CompactSpace (sp1)) :=
  propLogic16 _ _ fact490 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1421 : LocallyCompactSpace (sp1) :=
  propLogic6 _ _ fact492 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1422 : PrespectralSpace (sp1) :=
  propLogic6 _ _ fact494 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1423 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic16 _ _ fact496 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1424 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic16 _ _ fact498 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1425 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3116 : Nonempty (sp11) := condition1408
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact1426 : ¬(Finite (sp1)) :=
  propLogic16 _ _ fact500 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1427 : ¬(Countable (sp1)) :=
  propLogic16 _ _ fact502 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1428 : FirstCountableTopology (sp1) :=
  propLogic6 _ _ fact504 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1429 : SecondCountableTopology (sp1) :=
  propLogic6 _ _ fact506 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1430 : BaireSpace (sp1) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1431 : T0Space (sp1) :=
  propLogic6 _ _ fact509 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1432 : TopologyByExample.TDSpace (sp14) :=
  propLogic6 _ _ fact510 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1433 : Nonempty (sp35) := by
  have h3134 : Nonempty TopologyByExample.KhalimskyLine := condition487
  let : Nonempty TopologyByExample.KhalimskyLine := h3134
  have h3133 : Nonempty (sp35) := inferInstance
  exact h3133
private theorem fact1434 : ¬(T1Space (sp14)) :=
  have _h3135 : Nonempty (sp35) := condition1433
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1435 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h3138 : Nonempty (sp35) := condition1433
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1436 : ¬(T2Space (sp14)) :=
  have _h3141 : Nonempty (sp35) := condition1433
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1437 : TopologyByExample.DSpace (sp14) :=
  propLogic6 _ _ fact514 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1438 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic16 _ _ fact515 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1439 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic16 _ _ fact516 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1440 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ fact517 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1441 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic23 _ _ _ fact518 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1442 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic16 _ _ fact519 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1443 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic16 _ _ fact520 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1444 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic6 _ _ fact521 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1445 : ¬(CompactSpace (sp14)) :=
  propLogic16 _ _ fact522 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1446 : LocallyCompactSpace (sp14) :=
  propLogic6 _ _ fact523 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1447 : PrespectralSpace (sp14) :=
  propLogic6 _ _ fact524 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1448 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic16 _ _ fact525 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1449 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic16 _ _ fact526 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1450 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h3170 : Nonempty (sp35) := condition1433
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1451 : ¬(Finite (sp14)) :=
  propLogic16 _ _ fact528 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1452 : ¬(Countable (sp14)) :=
  propLogic16 _ _ fact529 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1453 : FirstCountableTopology (sp14) :=
  propLogic6 _ _ fact530 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1454 : SecondCountableTopology (sp14) :=
  propLogic6 _ _ fact531 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1455 : BaireSpace (sp14) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1456 : T0Space (sp14) :=
  propLogic6 _ _ fact533 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1457 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic27 _ _ _ Shared03.fact877 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1458 : ¬(T1Space (sp25)) :=
  propLogic27 _ _ _ Shared01.fact324 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1459 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic27 _ _ _ Shared01.fact322 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1460 : ¬(T2Space (sp25)) :=
  propLogic27 _ _ _ Shared01.fact325 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1461 : TopologyByExample.DSpace (sp25) :=
  propLogic30 _ _ _ Shared01.fact315 fact477 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1462 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic10 _ _ _ Shared02.fact393 Shared03.fact460 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1463 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic30 _ _ _ Shared01.fact317 fact1462 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1464 : TopologyByExample.SoberSpace (sp52) :=
  propLogic10 _ _ _ Shared02.fact387 Shared03.fact459 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1465 : TopologyByExample.SoberSpace (sp25) :=
  propLogic30 _ _ _ Shared01.fact316 fact1464 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1466 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic27 _ _ _ Shared03.fact878 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1467 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h3206 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h3207 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic67 _ _ _ _ _ Shared03.fact489 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1468 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic28 _ _ _ fact1467 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1469 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h3212 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h3213 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic14 _ _ _ Shared03.fact456 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1470 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic28 _ _ _ fact1469 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1471 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h3218 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h3219 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic14 _ _ _ Shared03.fact455 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1472 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic28 _ _ _ fact1471 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1473 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic30 _ _ _ Shared03.fact892 fact485 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1474 : ¬(CompactSpace (sp25)) :=
  propLogic28 _ _ _ fact489 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1475 : LocallyCompactSpace (sp25) :=
  propLogic30 _ _ _ Shared03.fact891 fact491 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1476 : PrespectralSpace (sp25) :=
  propLogic30 _ _ _ Shared03.fact889 fact493 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1477 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic28 _ _ _ fact495 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1478 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic28 _ _ _ fact497 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1479 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic27 _ _ _ Shared01.fact327 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1480 : ¬(Finite (sp25)) :=
  propLogic27 _ _ _ Shared02.fact1206 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1481 : ¬(Countable (sp25)) :=
  propLogic28 _ _ _ fact501 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1482 : FirstCountableTopology (sp25) :=
  propLogic30 _ _ _ Shared03.fact898 fact503 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1483 : SecondCountableTopology (sp25) :=
  propLogic30 _ _ _ Shared03.fact897 fact505 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1484 : BaireSpace (sp52) :=
  have _h3246 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h3247 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic69 _ _ _ _ _ _ _ Shared03.fact910 Shared03.fact426 Shared03.fact460 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1485 : BaireSpace (sp25) :=
  propLogic30 _ _ _ Shared01.fact318 fact1484 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1486 : T0Space (sp25) :=
  propLogic30 _ _ _ Shared03.fact876 fact508 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1487 : TopologyByExample.TDSpace (sp52) :=
  propLogic10 _ _ _ Shared02.fact389 Shared03.fact437 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1488 : ¬(T1Space (sp52)) :=
  have _h3255 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h3256 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic20 _ _ _ Shared03.fact867 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1489 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h3259 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h3260 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic66 _ _ _ Shared03.fact484 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1490 : ¬(T2Space (sp52)) :=
  have _h3263 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h3264 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic14 _ _ _ Shared03.fact503 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1491 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h3267 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h3268 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic14 _ _ _ Shared03.fact452 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1492 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h3271 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h3272 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic14 _ _ _ Shared03.fact450 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1493 : ¬(Finite (sp52)) :=
  have _h3275 : Nonempty TopologyByExample.KhalimskyLine := condition487
  have _h3276 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition488
  propLogic14 _ _ _ Shared03.fact478 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1494 : TopologyByExample.TDSpace (sp59) :=
  propLogic70 _ _ _ Shared00.fact423 Shared02.fact427 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1495 : ¬(T1Space (sp59)) :=
  propLogic25 _ _ _ Shared03.fact957 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1496 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic25 _ _ _ Shared03.fact937 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1497 : ¬(T2Space (sp59)) :=
  propLogic25 _ _ _ Shared03.fact959 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1498 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic25 _ _ _ Shared03.fact930 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1499 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic25 _ _ _ Shared03.fact952 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1500 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic25 _ _ _ Shared03.fact953 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1501 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic13 _ _ _ Shared00.fact396 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1502 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic13 _ _ _ Shared00.fact424 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1503 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic13 _ _ _ Shared00.fact402 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1504 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic13 _ _ _ Shared00.fact401 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1505 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared00.fact413 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1506 : ¬(CompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared00.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1507 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared00.fact400 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1508 : ¬(PrespectralSpace (sp59)) :=
  propLogic13 _ _ _ Shared00.fact409 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1509 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic70 _ _ _ Shared00.fact405 Shared02.fact412 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1510 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic13 _ _ _ Shared00.fact422 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1511 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic13 _ _ _ Shared00.fact427 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1512 : ¬(Finite (sp59)) :=
  propLogic13 _ _ _ Shared00.fact419 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1513 : ¬(Countable (sp59)) :=
  propLogic13 _ _ _ Shared00.fact416 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1514 : FirstCountableTopology (sp59) :=
  propLogic70 _ _ _ Shared00.fact421 Shared03.fact934 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1515 : SecondCountableTopology (sp59) :=
  propLogic70 _ _ _ Shared00.fact420 Shared03.fact948 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1516 : BaireSpace (sp59) :=
  propLogic70 _ _ _ Shared00.fact403 Shared03.fact909 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1517 : T0Space (sp59) :=
  propLogic70 _ _ _ Shared00.fact425 Shared03.fact951 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1518 : TopologyByExample.TDSpace (sp31) :=
  propLogic6 _ _ fact1494 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1519 : Nonempty (sp59) := by
  have h3330 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1254
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3330
  have h3329 : Nonempty (sp59) := inferInstance
  exact h3329
private theorem fact1520 : ¬(T1Space (sp31)) :=
  have _h3331 : Nonempty (sp59) := condition1519
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1521 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h3334 : Nonempty (sp59) := condition1519
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1522 : ¬(T2Space (sp31)) :=
  have _h3337 : Nonempty (sp59) := condition1519
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1523 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic16 _ _ fact1498 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1524 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic16 _ _ fact1499 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1525 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic16 _ _ fact1500 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1526 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic16 _ _ fact1501 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1527 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic16 _ _ fact1502 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1528 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic16 _ _ fact1503 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1529 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic16 _ _ fact1504 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1530 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic16 _ _ fact1505 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1531 : CompactSpace (sp31) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1532 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic16 _ _ fact1507 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1533 : ¬(PrespectralSpace (sp31)) :=
  propLogic16 _ _ fact1508 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1534 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic6 _ _ fact1509 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1535 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic16 _ _ fact1510 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1536 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h3366 : Nonempty (sp59) := condition1519
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1537 : ¬(Finite (sp31)) :=
  propLogic16 _ _ fact1512 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1538 : ¬(Countable (sp31)) :=
  propLogic16 _ _ fact1513 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1539 : FirstCountableTopology (sp31) :=
  propLogic6 _ _ fact1514 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1540 : SecondCountableTopology (sp31) :=
  propLogic6 _ _ fact1515 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1541 : BaireSpace (sp31) :=
  propLogic6 _ _ fact1516 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1542 : T0Space (sp31) :=
  propLogic6 _ _ fact1517 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1543 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic16 _ _ fact601 («conditional_rule.closed-extension-t-d» (X := (sp16)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1544 : Nonempty (sp16) := by
  have h3384 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  let : Nonempty TopologyByExample.NatTopScottSpace := h3384
  have h3383 : Nonempty (sp16) := inferInstance
  exact h3383
private theorem fact1545 : ¬(T1Space (sp2)) :=
  have _h3385 : Nonempty (sp16) := condition1544
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp16)))
private theorem fact1546 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3388 : Nonempty (sp16) := condition1544
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp16)))
private theorem fact1547 : ¬(T2Space (sp2)) :=
  have _h3391 : Nonempty (sp16) := condition1544
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp16)))
private theorem fact1548 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic16 _ _ fact606 («conditional_rule.closed-extension-d-space» (X := (sp16)))
private theorem fact1549 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic16 _ _ fact608 («conditional_rule.closed-extension-well-filtered» (X := (sp16)))
private theorem fact1550 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic16 _ _ fact610 («conditional_rule.closed-extension-sober» (X := (sp16)))
private theorem fact1551 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic15 _ _ fact611 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp16)))
private theorem fact1552 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic23 _ _ _ fact613 («conditional_rule.closed-extension-scott» (X := (sp16)))
private theorem fact1553 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic16 _ _ fact615 («conditional_rule.closed-extension-b-space» (X := (sp16)))
private theorem fact1554 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic16 _ _ fact617 («conditional_rule.closed-extension-c-space» (X := (sp16)))
private theorem fact1555 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic6 _ _ fact619 («conditional_rule.closed-extension-core-compact» (X := (sp16)))
private theorem fact1556 : ¬(CompactSpace (sp2)) :=
  propLogic16 _ _ fact621 («conditional_rule.closed-extension-compact» (X := (sp16)))
private theorem fact1557 : LocallyCompactSpace (sp2) :=
  propLogic6 _ _ fact623 («conditional_rule.closed-extension-locally-compact» (X := (sp16)))
private theorem fact1558 : PrespectralSpace (sp2) :=
  propLogic6 _ _ fact625 («conditional_rule.closed-extension-compact-open-basis» (X := (sp16)))
private theorem fact1559 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic6 _ _ fact627 («conditional_rule.closed-extension-coherent» (X := (sp16)))
private theorem fact1560 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic16 _ _ fact629 («conditional_rule.closed-extension-noetherian» (X := (sp16)))
private theorem fact1561 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3420 : Nonempty (sp16) := condition1544
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp16)))
private theorem fact1562 : ¬(Finite (sp2)) :=
  propLogic16 _ _ fact631 («conditional_rule.closed-extension-finite» (X := (sp16)))
private theorem fact1563 : Countable (sp2) :=
  propLogic6 _ _ fact633 («conditional_rule.closed-extension-countable» (X := (sp16)))
private theorem fact1564 : FirstCountableTopology (sp2) :=
  propLogic6 _ _ fact635 («conditional_rule.closed-extension-first-countable» (X := (sp16)))
private theorem fact1565 : SecondCountableTopology (sp2) :=
  propLogic6 _ _ fact637 («conditional_rule.closed-extension-second-countable» (X := (sp16)))
private theorem fact1566 : BaireSpace (sp2) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp16)))
private theorem fact1567 : T0Space (sp2) :=
  propLogic6 _ _ fact641 («conditional_rule.closed-extension-t0» (X := (sp16)))
private theorem fact1568 : TopologyByExample.TDSpace (sp20) :=
  propLogic6 _ _ fact642 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1569 : Nonempty (sp42) := by
  have h3438 : Nonempty TopologyByExample.KhalimskyLine := condition487
  let : Nonempty TopologyByExample.KhalimskyLine := h3438
  have h3437 : Nonempty (sp42) := inferInstance
  exact h3437
private theorem fact1570 : ¬(T1Space (sp20)) :=
  have _h3439 : Nonempty (sp42) := condition1569
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1571 : ¬(TopologyByExample.KCSpace (sp20)) :=
  have _h3442 : Nonempty (sp42) := condition1569
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1572 : ¬(T2Space (sp20)) :=
  have _h3445 : Nonempty (sp42) := condition1569
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1573 : ¬(TopologyByExample.DSpace (sp20)) :=
  propLogic16 _ _ fact605 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1574 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic16 _ _ fact607 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1575 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic16 _ _ fact609 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1576 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic15 _ _ fact646 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1577 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic23 _ _ _ fact612 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1578 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic16 _ _ fact614 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1579 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic16 _ _ fact616 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1580 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic6 _ _ fact618 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1581 : ¬(CompactSpace (sp20)) :=
  propLogic16 _ _ fact620 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1582 : LocallyCompactSpace (sp20) :=
  propLogic6 _ _ fact622 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1583 : PrespectralSpace (sp20) :=
  propLogic6 _ _ fact624 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1584 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic6 _ _ fact626 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1585 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic16 _ _ fact628 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1586 : ¬(ZeroDimensionalSpace (sp20)) :=
  have _h3474 : Nonempty (sp42) := condition1569
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1587 : ¬(Finite (sp20)) :=
  propLogic16 _ _ fact648 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1588 : Countable (sp20) :=
  propLogic6 _ _ fact632 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1589 : FirstCountableTopology (sp20) :=
  propLogic6 _ _ fact634 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1590 : SecondCountableTopology (sp20) :=
  propLogic6 _ _ fact636 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1591 : BaireSpace (sp20) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1592 : T0Space (sp20) :=
  propLogic6 _ _ fact640 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1593 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic16 _ _ fact649 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1594 : ¬(T1Space (sp17)) :=
  have _h3491 : Nonempty (sp40) := condition728
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1595 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h3494 : Nonempty (sp40) := condition728
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1596 : ¬(T2Space (sp17)) :=
  have _h3497 : Nonempty (sp40) := condition728
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1597 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact653 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1598 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic16 _ _ fact654 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1599 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic16 _ _ fact655 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1600 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic15 _ _ fact656 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1601 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic23 _ _ _ fact657 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1602 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic16 _ _ fact658 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1603 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic16 _ _ fact659 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1604 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic6 _ _ fact660 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1605 : ¬(CompactSpace (sp17)) :=
  propLogic16 _ _ fact661 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1606 : LocallyCompactSpace (sp17) :=
  propLogic6 _ _ fact662 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1607 : PrespectralSpace (sp17) :=
  propLogic6 _ _ fact663 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1608 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic6 _ _ fact664 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1609 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic16 _ _ fact665 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1610 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h3526 : Nonempty (sp40) := condition728
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1611 : ¬(Finite (sp17)) :=
  propLogic16 _ _ fact667 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1612 : Countable (sp17) :=
  propLogic6 _ _ fact668 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1613 : FirstCountableTopology (sp17) :=
  propLogic6 _ _ fact669 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1614 : SecondCountableTopology (sp17) :=
  propLogic6 _ _ fact670 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1615 : BaireSpace (sp17) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1616 : T0Space (sp17) :=
  propLogic6 _ _ fact672 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1617 : TopologyByExample.TDSpace (sp43) :=
  propLogic6 _ _ fact673 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1618 : ¬(T1Space (sp43)) :=
  have _h3543 : Nonempty (sp68) := condition753
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1619 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h3546 : Nonempty (sp68) := condition753
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1620 : ¬(T2Space (sp43)) :=
  have _h3549 : Nonempty (sp68) := condition753
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1621 : TopologyByExample.DSpace (sp43) :=
  propLogic6 _ _ fact677 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1622 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic16 _ _ fact678 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1623 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic16 _ _ fact679 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1624 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic15 _ _ fact680 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1625 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic23 _ _ _ fact681 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1626 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic16 _ _ fact682 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1627 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic16 _ _ fact683 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1628 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic6 _ _ fact684 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1629 : ¬(CompactSpace (sp43)) :=
  propLogic16 _ _ fact685 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1630 : LocallyCompactSpace (sp43) :=
  propLogic6 _ _ fact686 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1631 : PrespectralSpace (sp43) :=
  propLogic6 _ _ fact687 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1632 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic6 _ _ fact688 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1633 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic16 _ _ fact689 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1634 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h3578 : Nonempty (sp68) := condition753
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1635 : ¬(Finite (sp43)) :=
  propLogic16 _ _ fact691 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1636 : Countable (sp43) :=
  propLogic6 _ _ fact692 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1637 : FirstCountableTopology (sp43) :=
  propLogic6 _ _ fact693 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1638 : SecondCountableTopology (sp43) :=
  propLogic6 _ _ fact694 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1639 : BaireSpace (sp43) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1640 : T0Space (sp43) :=
  propLogic6 _ _ fact696 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1641 : TopologyByExample.DSpace (sp57) :=
  propLogic18 _ _ _ Shared01.fact315 Shared03.fact854 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1642 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic18 _ _ _ Shared01.fact317 Shared02.fact393 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1643 : TopologyByExample.SoberSpace (sp57) :=
  propLogic18 _ _ _ Shared01.fact316 Shared02.fact387 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1644 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic18 _ _ _ Shared01.fact323 Shared03.fact855 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1645 : BaireSpace (sp57) :=
  propLogic18 _ _ _ Shared01.fact318 Shared03.fact910 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1646 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic51 _ _ fact727 («conditional_rule.closed-extension-t-d» (X := (sp19)))
private theorem fact1647 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact1646 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1648 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic51 _ _ fact733 («conditional_rule.closed-extension-well-filtered» (X := (sp19)))
private theorem fact1649 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic3 _ _ fact1648 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1650 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp19)))
private theorem fact1651 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp19)) :=
  have _h3615 : Nonempty (sp40) := condition728
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp40)))
private theorem fact1652 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic21 _ _ fact1651 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp19)))
private theorem fact1653 : ¬(T2Space (sp3)) :=
  propLogic35 _ _ _ fact1650 fact1652 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1654 : TopologyByExample.DSpace (sp3) :=
  propLogic47 _ _ fact732 («conditional_rule.closed-extension-d-space» (X := (sp19)))
private theorem fact1655 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic51 _ _ fact734 («conditional_rule.closed-extension-sober» (X := (sp19)))
private theorem fact1656 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic21 _ _ fact735 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp19)))
private theorem fact1657 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact736 («conditional_rule.closed-extension-scott» (X := (sp19)))
private theorem fact1658 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic51 _ _ fact737 («conditional_rule.closed-extension-b-space» (X := (sp19)))
private theorem fact1659 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic51 _ _ fact738 («conditional_rule.closed-extension-c-space» (X := (sp19)))
private theorem fact1660 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic47 _ _ fact739 («conditional_rule.closed-extension-core-compact» (X := (sp19)))
private theorem fact1661 : CompactSpace (sp3) :=
  propLogic47 _ _ fact740 («conditional_rule.closed-extension-compact» (X := (sp19)))
private theorem fact1662 : LocallyCompactSpace (sp3) :=
  propLogic47 _ _ fact741 («conditional_rule.closed-extension-locally-compact» (X := (sp19)))
private theorem fact1663 : PrespectralSpace (sp3) :=
  propLogic47 _ _ fact742 («conditional_rule.closed-extension-compact-open-basis» (X := (sp19)))
private theorem fact1664 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic47 _ _ fact743 («conditional_rule.closed-extension-coherent» (X := (sp19)))
private theorem fact1665 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic51 _ _ fact744 («conditional_rule.closed-extension-noetherian» (X := (sp19)))
private theorem fact1666 : PreconnectedSpace (sp3) :=
  propLogic5 _ _ fact1650 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1667 : ¬(IndiscreteTopology (sp3)) :=
  propLogic3 _ _ fact1665 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1668 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ fact1666 fact1667 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1669 : ¬(Finite (sp3)) :=
  propLogic51 _ _ fact746 («conditional_rule.closed-extension-finite» (X := (sp19)))
private theorem fact1670 : Countable (sp3) :=
  propLogic47 _ _ fact747 («conditional_rule.closed-extension-countable» (X := (sp19)))
private theorem fact1671 : FirstCountableTopology (sp3) :=
  propLogic47 _ _ fact748 («conditional_rule.closed-extension-first-countable» (X := (sp19)))
private theorem fact1672 : SecondCountableTopology (sp3) :=
  propLogic47 _ _ fact749 («conditional_rule.closed-extension-second-countable» (X := (sp19)))
private theorem fact1673 : BaireSpace (sp3) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp19)))
private theorem fact1674 : T0Space (sp3) :=
  propLogic47 _ _ fact751 («conditional_rule.closed-extension-t0» (X := (sp19)))
private theorem fact1675 : TopologyByExample.TDSpace (sp23) :=
  propLogic47 _ _ fact752 («conditional_rule.closed-extension-t-d» (X := (sp46)))
private theorem fact1676 : TopologyByExample.PathPreconnectedSpace (sp23) :=
  propLogic17 _ («conditional_rule.closed-extension-path-connected» (X := (sp46)))
private theorem fact1677 : PreconnectedSpace (sp23) :=
  propLogic5 _ _ fact1676 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp23)))
private theorem fact1678 : TopologyByExample.HasIsolatedPoint (sp23) :=
  propLogic17 _ («conditional_rule.closed-extension-isolated-point» (X := (sp46)))
private theorem fact1679 : PreconnectedSpace (sp46) :=
  propLogic17 _ («conditional_rule.open-extension-connected» (X := (sp68)))
private theorem fact1680 : ¬(TotallyDisconnectedSpace (sp68)) :=
  propLogic14 _ _ _ Shared02.fact209 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1681 : ¬(TopologyByExample.HasDispersionPoint (sp46)) :=
  propLogic119 _ _ fact1680 («conditional_rule.open-extension-dispersion-point» (X := (sp68)))
private theorem fact1682 : ¬(CompletelyNormalSpace (sp68)) :=
  propLogic14 _ _ _ Shared02.fact194 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1683 : ¬(CompletelyNormalSpace (sp46)) :=
  propLogic16 _ _ fact1682 («conditional_rule.open-extension-completely-normal» (X := (sp68)))
private theorem fact1684 : ¬(TopologyByExample.BiconnectedSpace (sp46)) :=
  propLogic121 _ _ _ _ fact754 fact1681 fact1683 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp46)) (h1 := h1) (h3 := h3))
private theorem fact1685 : ¬(TopologyByExample.BiconnectedSpace (sp23)) :=
  propLogic122 _ _ _ fact1679 fact1684 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp46)))
private theorem fact1686 : ¬(Subsingleton (sp23)) :=
  propLogic1 _ _ fact1685 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp23)))
private theorem fact1687 : ¬(T1Space (sp23)) :=
  propLogic68 _ _ _ _ fact1677 fact1678 fact1686 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp23)))
private theorem fact1688 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic51 _ _ fact758 («conditional_rule.closed-extension-well-filtered» (X := (sp46)))
private theorem fact1689 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic3 _ _ fact1688 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp23)))
private theorem fact1690 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp46)) :=
  have _h3694 : Nonempty (sp68) := condition753
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1691 : ¬(TopologyByExample.ArcConnectedSpace (sp23)) :=
  propLogic21 _ _ fact1690 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp46)))
private theorem fact1692 : ¬(T2Space (sp23)) :=
  propLogic35 _ _ _ fact1676 fact1691 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp23)))
private theorem fact1693 : TopologyByExample.DSpace (sp23) :=
  propLogic47 _ _ fact757 («conditional_rule.closed-extension-d-space» (X := (sp46)))
private theorem fact1694 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic51 _ _ fact759 («conditional_rule.closed-extension-sober» (X := (sp46)))
private theorem fact1695 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic21 _ _ fact760 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp46)))
private theorem fact1696 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic98 _ _ _ fact761 («conditional_rule.closed-extension-scott» (X := (sp46)))
private theorem fact1697 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic51 _ _ fact762 («conditional_rule.closed-extension-b-space» (X := (sp46)))
private theorem fact1698 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic51 _ _ fact763 («conditional_rule.closed-extension-c-space» (X := (sp46)))
private theorem fact1699 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic47 _ _ fact764 («conditional_rule.closed-extension-core-compact» (X := (sp46)))
private theorem fact1700 : CompactSpace (sp23) :=
  propLogic47 _ _ fact765 («conditional_rule.closed-extension-compact» (X := (sp46)))
private theorem fact1701 : LocallyCompactSpace (sp23) :=
  propLogic47 _ _ fact766 («conditional_rule.closed-extension-locally-compact» (X := (sp46)))
private theorem fact1702 : PrespectralSpace (sp23) :=
  propLogic47 _ _ fact767 («conditional_rule.closed-extension-compact-open-basis» (X := (sp46)))
private theorem fact1703 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic47 _ _ fact768 («conditional_rule.closed-extension-coherent» (X := (sp46)))
private theorem fact1704 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic51 _ _ fact769 («conditional_rule.closed-extension-noetherian» (X := (sp46)))
private theorem fact1705 : ¬(IndiscreteTopology (sp23)) :=
  propLogic3 _ _ fact1704 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp23)))
private theorem fact1706 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic32 _ _ _ fact1677 fact1705 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp23)))
private theorem fact1707 : ¬(Finite (sp23)) :=
  propLogic51 _ _ fact771 («conditional_rule.closed-extension-finite» (X := (sp46)))
private theorem fact1708 : Countable (sp23) :=
  propLogic47 _ _ fact772 («conditional_rule.closed-extension-countable» (X := (sp46)))
private theorem fact1709 : FirstCountableTopology (sp23) :=
  propLogic47 _ _ fact773 («conditional_rule.closed-extension-first-countable» (X := (sp46)))
private theorem fact1710 : SecondCountableTopology (sp23) :=
  propLogic47 _ _ fact774 («conditional_rule.closed-extension-second-countable» (X := (sp46)))
private theorem fact1711 : BaireSpace (sp23) :=
  propLogic17 _ («conditional_rule.closed-extension-baire» (X := (sp46)))
private theorem fact1712 : T0Space (sp23) :=
  propLogic47 _ _ fact776 («conditional_rule.closed-extension-t0» (X := (sp46)))
private theorem fact1713 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic16 _ _ Shared03.fact904 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1714 : Nonempty (sp57) := by
  have h3742 : Nonempty TopologyByExample.NatTopScottSpace := condition778
  let : Nonempty TopologyByExample.NatTopScottSpace := h3742
  have h3741 : Nonempty (sp57) := inferInstance
  exact h3741
private theorem fact1715 : ¬(T1Space (sp30)) :=
  have _h3743 : Nonempty (sp57) := condition1714
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1716 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3746 : Nonempty (sp57) := condition1714
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1717 : ¬(T2Space (sp30)) :=
  have _h3749 : Nonempty (sp57) := condition1714
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1718 : TopologyByExample.DSpace (sp30) :=
  propLogic6 _ _ fact1641 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1719 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic6 _ _ fact1642 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1720 : TopologyByExample.SoberSpace (sp30) :=
  propLogic6 _ _ fact1643 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1721 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic16 _ _ Shared03.fact879 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1722 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic6 _ _ fact1644 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1723 : TopologyByExample.BSpace (sp30) :=
  propLogic6 _ _ Shared03.fact881 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1724 : TopologyByExample.CSpace (sp30) :=
  propLogic6 _ _ Shared03.fact883 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1725 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic6 _ _ Shared03.fact893 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1726 : CompactSpace (sp30) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1727 : LocallyCompactSpace (sp30) :=
  propLogic6 _ _ Shared03.fact901 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1728 : PrespectralSpace (sp30) :=
  propLogic6 _ _ Shared03.fact890 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1729 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic6 _ _ Shared03.fact887 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1730 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic16 _ _ Shared03.fact902 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1731 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3778 : Nonempty (sp57) := condition1714
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1732 : ¬(Finite (sp30)) :=
  propLogic16 _ _ Shared03.fact896 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1733 : Countable (sp30) :=
  propLogic6 _ _ Shared03.fact895 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1734 : FirstCountableTopology (sp30) :=
  propLogic6 _ _ Shared03.fact899 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1735 : SecondCountableTopology (sp30) :=
  propLogic6 _ _ Shared03.fact903 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1736 : BaireSpace (sp30) :=
  propLogic6 _ _ fact1645 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1737 : T0Space (sp30) :=
  propLogic6 _ _ Shared03.fact905 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1738 : TopologyByExample.TDSpace (sp63) :=
  propLogic6 _ _ Shared02.fact389 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1739 : ¬(T1Space (sp63)) :=
  have _h3795 : Nonempty TopologyByExample.KhalimskyLine := condition487
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1740 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h3798 : Nonempty TopologyByExample.KhalimskyLine := condition487
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1741 : ¬(T2Space (sp63)) :=
  have _h3801 : Nonempty TopologyByExample.KhalimskyLine := condition487
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1742 : TopologyByExample.DSpace (sp63) :=
  propLogic6 _ _ Shared03.fact854 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1743 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic6 _ _ Shared02.fact393 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1744 : TopologyByExample.SoberSpace (sp63) :=
  propLogic6 _ _ Shared02.fact387 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1745 : AlexandrovDiscrete (sp63) :=
  propLogic6 _ _ Shared03.fact832 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1746 : TopologyByExample.ScottTopologySpace (sp63) :=
  propLogic6 _ _ Shared03.fact855 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1747 : TopologyByExample.BSpace (sp63) :=
  propLogic6 _ _ Shared03.fact833 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1748 : TopologyByExample.CSpace (sp63) :=
  propLogic6 _ _ Shared03.fact853 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1749 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic6 _ _ Shared03.fact837 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1750 : CompactSpace (sp63) :=
  propLogic17 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1751 : LocallyCompactSpace (sp63) :=
  propLogic6 _ _ Shared03.fact836 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1752 : PrespectralSpace (sp63) :=
  propLogic6 _ _ Shared03.fact834 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1753 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic6 _ _ Shared03.fact886 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1754 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic16 _ _ Shared03.fact851 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1755 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h3830 : Nonempty TopologyByExample.KhalimskyLine := condition487
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1756 : ¬(Finite (sp63)) :=
  propLogic16 _ _ Shared03.fact840 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1757 : Countable (sp63) :=
  propLogic6 _ _ Shared03.fact857 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1758 : FirstCountableTopology (sp63) :=
  propLogic6 _ _ Shared03.fact842 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1759 : SecondCountableTopology (sp63) :=
  propLogic6 _ _ Shared03.fact858 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1760 : BaireSpace (sp63) :=
  propLogic6 _ _ Shared03.fact910 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1761 : T0Space (sp63) :=
  propLogic6 _ _ Shared03.fact862 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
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
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared02.fact1134, Shared02.fact1139, fact27, fact29, Shared02.fact1130, fact31, fact33, fact36, fact38, fact49, fact51, Shared02.fact1127, fact53, fact57, fact58, fact60, fact65, fact66, fact69, fact74, fact79, fact82, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared02.fact1134) (dec_false Shared02.fact1139) (dec_false fact27) (dec_false fact29) (dec_false Shared02.fact1130) (dec_false fact31) (dec_false fact33) (dec_false fact36) (dec_false fact38) (dec_false fact49) (dec_false fact51) (dec_true Shared02.fact1127) (dec_false fact53) (dec_true fact57) (dec_false fact58) (dec_false fact60) (dec_false fact65) (dec_false fact66) (dec_false fact69) (dec_false fact74) (dec_false fact79) (dec_false fact82) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared02.fact1137, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared03.fact1161, Shared03.fact1166, fact87, fact89, Shared03.fact1160, fact91, fact93, fact95, fact97, fact99, fact101, Shared03.fact1155, fact103, fact105, fact107, fact109, fact111, fact113, fact115, fact117, fact119, fact121, fact123⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared03.fact1161) (dec_false Shared03.fact1166) (dec_false fact87) (dec_false fact89) (dec_true Shared03.fact1160) (dec_false fact91) (dec_false fact93) (dec_false fact95) (dec_false fact97) (dec_false fact99) (dec_false fact101) (dec_true Shared03.fact1155) (dec_false fact103) (dec_true fact105) (dec_false fact107) (dec_false fact109) (dec_false fact111) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared03.fact1164, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact124, fact125, fact86, fact88, Shared03.fact1159, fact90, fact92, fact94, fact96, fact98, fact100, Shared03.fact1154, fact102, fact104, fact106, fact108, fact110, fact112, fact114, fact116, fact118, fact120, fact122⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact124) (dec_true fact125) (dec_false fact86) (dec_false fact88) (dec_true Shared03.fact1159) (dec_false fact90) (dec_false fact92) (dec_false fact94) (dec_false fact96) (dec_false fact98) (dec_false fact100) (dec_true Shared03.fact1154) (dec_false fact102) (dec_true fact104) (dec_false fact106) (dec_false fact108) (dec_false fact110) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact1163, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact129, fact130, fact132, fact133, fact135, fact137, fact139, fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact149, fact150, fact155, fact156, fact158, fact159, fact160, fact165⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact129) (dec_true fact130) (dec_true fact132) (dec_true fact133) (dec_true fact135) (dec_true fact137) (dec_true fact139) (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_false fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_true fact149) (dec_false fact150) (dec_false fact155) (dec_false fact156) (dec_true fact158) (dec_false fact159) (dec_false fact160) (dec_false fact165)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact167, realises179⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186, fact187, fact188, fact189, fact190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_true fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_true fact181) (dec_false fact182) (dec_false fact183) (dec_false fact184) (dec_false fact185) (dec_false fact186) (dec_false fact187) (dec_true fact188) (dec_false fact189) (dec_false fact190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact191, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact192) (dec_true fact193) (dec_false fact194) (dec_false fact195) (dec_true fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_true fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_false fact210) (dec_false fact211) (dec_true fact212) (dec_false fact213) (dec_false fact214)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact215, realises231⟩
-- 00000000000111000000100: open-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact216, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact216) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_false fact225) (dec_false fact226) (dec_false fact227) (dec_false fact228) (dec_true fact229) (dec_true fact230) (dec_true fact231) (dec_false fact232) (dec_false fact233) (dec_false fact234) (dec_false fact235) (dec_false fact236) (dec_false fact237) (dec_true fact238) (dec_false fact239) (dec_false fact240)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact241, realises235⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_true fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_false fact264)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact265, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_true fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_true fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_true fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_false fact288)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact289, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_true fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_false fact300) (dec_true fact301) (dec_false fact302) (dec_true fact303) (dec_false fact304) (dec_true fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_false fact309) (dec_true fact310) (dec_false fact311) (dec_false fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact313, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact314) (dec_true fact315) (dec_false fact316) (dec_false fact317) (dec_true fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_false fact324) (dec_true fact325) (dec_false fact326) (dec_true fact327) (dec_false fact328) (dec_true fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_true fact334) (dec_false fact335) (dec_false fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact337, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact338, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact338) (dec_false fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_true fact350) (dec_true fact351) (dec_true fact352) (dec_false fact353) (dec_true fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact362, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact363, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact363) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_true fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_true fact375) (dec_true fact376) (dec_true fact377) (dec_false fact378) (dec_true fact379) (dec_false fact380) (dec_false fact381) (dec_false fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact387, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared02.fact1133, Shared02.fact1138, fact26, fact28, Shared02.fact1129, fact30, fact32, fact388, fact389, fact390, fact391, Shared02.fact1126, fact52, fact56, fact392, fact59, fact393, fact394, fact395, fact396, fact398, fact400, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared02.fact1133) (dec_false Shared02.fact1138) (dec_false fact26) (dec_false fact28) (dec_false Shared02.fact1129) (dec_false fact30) (dec_false fact32) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_true Shared02.fact1126) (dec_false fact52) (dec_true fact56) (dec_false fact392) (dec_false fact59) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_true fact398) (dec_true fact400) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared02.fact1136, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_false fact406) (dec_false fact407) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_true fact412) (dec_false fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_true fact421) (dec_true fact422) (dec_false fact423)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact424, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact425, fact426, fact427, fact428, fact430, fact432, fact434, fact435, fact437, fact439, fact441, fact443, fact445, fact447, fact449, fact451, fact453, fact454, fact455, fact457, fact459, fact461, fact463⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact430) (dec_false fact432) (dec_false fact434) (dec_false fact435) (dec_false fact437) (dec_false fact439) (dec_false fact441) (dec_true fact443) (dec_false fact445) (dec_true fact447) (dec_true fact449) (dec_false fact451) (dec_false fact453) (dec_false fact454) (dec_false fact455) (dec_false fact457) (dec_true fact459) (dec_true fact461) (dec_false fact463)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact465, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact466, fact467, fact468, fact469, fact429, fact431, fact433, fact470, fact436, fact438, fact440, fact442, fact444, fact446, fact448, fact450, fact452, fact471, fact472, fact456, fact458, fact460, fact462⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact429) (dec_false fact431) (dec_false fact433) (dec_false fact470) (dec_false fact436) (dec_false fact438) (dec_false fact440) (dec_true fact442) (dec_false fact444) (dec_true fact446) (dec_true fact448) (dec_false fact450) (dec_false fact452) (dec_false fact471) (dec_false fact472) (dec_false fact456) (dec_true fact458) (dec_true fact460) (dec_false fact462)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact464, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact473, fact474, fact475, fact476, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact486, fact490, fact492, fact494, fact496, fact498, fact499, fact500, fact502, fact504, fact506, fact507⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_false fact476) (dec_true fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_false fact483) (dec_false fact484) (dec_true fact486) (dec_false fact490) (dec_true fact492) (dec_true fact494) (dec_false fact496) (dec_false fact498) (dec_false fact499) (dec_false fact500) (dec_false fact502) (dec_true fact504) (dec_true fact506) (dec_false fact507)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact509, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact510, fact511, fact512, fact513, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_true fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_true fact521) (dec_false fact522) (dec_true fact523) (dec_true fact524) (dec_false fact525) (dec_false fact526) (dec_false fact527) (dec_false fact528) (dec_false fact529) (dec_true fact530) (dec_true fact531) (dec_false fact532)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact533, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact534, fact535, fact536, fact537, fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact534) (dec_false fact535) (dec_false fact536) (dec_false fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_true fact554) (dec_true fact555) (dec_false fact556)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact557, realises372⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact558, fact560, fact561, fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact558) (dec_false fact560) (dec_false fact561) (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_true fact571) (dec_false fact572) (dec_false fact573) (dec_true fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact579) (dec_true fact580) (dec_false fact581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact582, realises381⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact128, fact127, fact131, fact126, fact134, fact136, fact138, fact586, fact587, fact591, fact590, fact592, fact595, fact589, fact596, fact148, fact597, fact154, fact599, fact157, fact593, fact600, fact164⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact128) (dec_true fact127) (dec_true fact131) (dec_true fact126) (dec_true fact134) (dec_true fact136) (dec_true fact138) (dec_false fact586) (dec_false fact587) (dec_false fact591) (dec_false fact590) (dec_false fact592) (dec_false fact595) (dec_false fact589) (dec_false fact596) (dec_true fact148) (dec_false fact597) (dec_false fact154) (dec_false fact599) (dec_true fact157) (dec_true fact593) (dec_true fact600) (dec_false fact164)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact166, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact601, fact602, fact603, fact604, fact606, fact608, fact610, fact611, fact613, fact615, fact617, fact619, fact621, fact623, fact625, fact627, fact629, fact630, fact631, fact633, fact635, fact637, fact639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_false fact604) (dec_false fact606) (dec_false fact608) (dec_false fact610) (dec_false fact611) (dec_false fact613) (dec_false fact615) (dec_false fact617) (dec_true fact619) (dec_false fact621) (dec_true fact623) (dec_true fact625) (dec_true fact627) (dec_false fact629) (dec_false fact630) (dec_false fact631) (dec_true fact633) (dec_true fact635) (dec_true fact637) (dec_false fact639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact641, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact642, fact643, fact644, fact645, fact605, fact607, fact609, fact646, fact612, fact614, fact616, fact618, fact620, fact622, fact624, fact626, fact628, fact647, fact648, fact632, fact634, fact636, fact638⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_false fact605) (dec_false fact607) (dec_false fact609) (dec_false fact646) (dec_false fact612) (dec_false fact614) (dec_false fact616) (dec_true fact618) (dec_false fact620) (dec_true fact622) (dec_true fact624) (dec_true fact626) (dec_false fact628) (dec_false fact647) (dec_false fact648) (dec_true fact632) (dec_true fact634) (dec_true fact636) (dec_false fact638)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact640, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665, fact666, fact667, fact668, fact669, fact670, fact671⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact649) (dec_false fact650) (dec_false fact651) (dec_false fact652) (dec_true fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_false fact659) (dec_true fact660) (dec_false fact661) (dec_true fact662) (dec_true fact663) (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_true fact668) (dec_true fact669) (dec_true fact670) (dec_false fact671)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact672, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact673) (dec_false fact674) (dec_false fact675) (dec_false fact676) (dec_true fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_false fact683) (dec_true fact684) (dec_false fact685) (dec_true fact686) (dec_true fact687) (dec_true fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_true fact692) (dec_true fact693) (dec_true fact694) (dec_false fact695)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact696, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact707, fact709, fact710, fact711, fact712, fact713, fact715, fact716, fact717, fact718, fact720, fact721, fact722, fact723⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_true fact705) (dec_true fact707) (dec_true fact709) (dec_true fact710) (dec_false fact711) (dec_true fact712) (dec_true fact713) (dec_true fact715) (dec_false fact716) (dec_false fact717) (dec_false fact718) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_false fact723)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact724, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact725, Shared03.fact868, Shared03.fact849, Shared03.fact873, Shared03.fact839, Shared03.fact874, Shared03.fact860, fact726, Shared03.fact856, fact706, fact708, Shared03.fact838, Shared03.fact831, Shared03.fact850, Shared03.fact835, fact714, Shared03.fact852, Shared03.fact875, Shared03.fact841, fact719, Shared03.fact843, Shared03.fact859, Shared03.fact827⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact725) (dec_false Shared03.fact868) (dec_false Shared03.fact849) (dec_false Shared03.fact873) (dec_false Shared03.fact839) (dec_false Shared03.fact874) (dec_false Shared03.fact860) (dec_true fact726) (dec_true Shared03.fact856) (dec_true fact706) (dec_true fact708) (dec_true Shared03.fact838) (dec_false Shared03.fact831) (dec_true Shared03.fact850) (dec_true Shared03.fact835) (dec_true fact714) (dec_false Shared03.fact852) (dec_false Shared03.fact875) (dec_false Shared03.fact841) (dec_true fact719) (dec_true Shared03.fact843) (dec_true Shared03.fact859) (dec_false Shared03.fact827)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact863, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact727, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact727) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_true fact732) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_true fact739) (dec_true fact740) (dec_true fact741) (dec_true fact742) (dec_true fact743) (dec_false fact744) (dec_false fact745) (dec_false fact746) (dec_true fact747) (dec_true fact748) (dec_true fact749) (dec_false fact750)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact751, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact752, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact752) (dec_false fact754) (dec_false fact755) (dec_false fact756) (dec_true fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_true fact772) (dec_true fact773) (dec_true fact774) (dec_false fact775)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact776, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact777, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact777) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_true fact791) (dec_true fact792) (dec_true fact793) (dec_true fact794) (dec_false fact795) (dec_false fact796) (dec_false fact797) (dec_true fact798) (dec_true fact799) (dec_true fact800) (dec_false fact801)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact802, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact803, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact803) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_true fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_true fact815) (dec_true fact816) (dec_true fact817) (dec_true fact818) (dec_true fact819) (dec_false fact820) (dec_false fact821) (dec_false fact822) (dec_true fact823) (dec_true fact824) (dec_true fact825) (dec_false fact826)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact827, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact828, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact828) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_false fact842) (dec_true fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_false fact847) (dec_false fact848) (dec_false fact849) (dec_false fact850) (dec_false fact851) (dec_true fact852)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact853, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact854, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact854) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_true fact860) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_true fact867) (dec_false fact868) (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_true fact878)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact879, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_true fact884) (dec_true fact885) (dec_true fact886) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_false fact890) (dec_true fact891) (dec_false fact892) (dec_true fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_true fact902)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact903, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact904, fact906, fact907, fact908, fact910, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact932⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact904) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_true fact910) (dec_true fact912) (dec_true fact913) (dec_false fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_true fact920) (dec_true fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_true fact932)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact933, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact934) (dec_false fact935) (dec_false fact936) (dec_false fact937) (dec_true fact938) (dec_true fact939) (dec_true fact940) (dec_false fact941) (dec_false fact942) (dec_false fact943) (dec_false fact944) (dec_true fact945) (dec_true fact946) (dec_true fact947) (dec_false fact948) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_true fact957)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact958, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared02.fact404, Shared02.fact403, fact40, fact959, fact909, fact911, fact54, fact35, fact37, fact48, fact50, Shared02.fact401, fact919, fact55, fact47, fact949, fact64, fact46, fact68, fact73, fact78, fact81, fact931⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared02.fact404) (dec_true Shared02.fact403) (dec_true fact40) (dec_true fact959) (dec_true fact909) (dec_true fact911) (dec_true fact54) (dec_false fact35) (dec_false fact37) (dec_false fact48) (dec_false fact50) (dec_true Shared02.fact401) (dec_true fact919) (dec_true fact55) (dec_false fact47) (dec_true fact949) (dec_false fact64) (dec_false fact46) (dec_false fact68) (dec_false fact73) (dec_false fact78) (dec_false fact81) (dec_true fact931)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared02.fact406, realises629⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact960) (dec_false fact961) (dec_false fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_true fact971) (dec_false fact972) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980) (dec_false fact981) (dec_true fact982)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact983, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact984, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact984) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_true fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_true fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_true fact1005) (dec_false fact1006) (dec_true fact1007)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1008, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_true fact1013) (dec_true fact1014) (dec_true fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_true fact1031)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1032, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1033, fact1035, fact1037, fact1041, fact1034, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1036, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1033) (dec_false fact1035) (dec_false fact1037) (dec_false fact1041) (dec_false fact1034) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_false fact1046) (dec_false fact1047) (dec_true fact1048) (dec_true fact1049) (dec_true fact1050) (dec_false fact1051) (dec_false fact1036) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_false fact1055) (dec_true fact1056) (dec_false fact1057) (dec_true fact1058)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1059, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_true fact1071) (dec_false fact1072) (dec_true fact1073) (dec_false fact1074) (dec_true fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_true fact1080) (dec_false fact1081) (dec_true fact1082)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1083, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1084, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1084) (dec_false fact1086) (dec_false fact1087) (dec_false fact1088) (dec_true fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_true fact1096) (dec_false fact1097) (dec_true fact1098) (dec_false fact1099) (dec_true fact1100) (dec_false fact1101) (dec_false fact1102) (dec_false fact1103) (dec_false fact1104) (dec_true fact1105) (dec_false fact1106) (dec_true fact1107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1108, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1109) (dec_false fact1110) (dec_false fact1111) (dec_false fact1112) (dec_true fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_true fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_true fact1131)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1132, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_false fact1136) (dec_true fact1137) (dec_true fact1138) (dec_true fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_true fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_true fact1155)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1156, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1157) (dec_false fact1158) (dec_false fact1159) (dec_false fact1160) (dec_true fact1161) (dec_true fact1162) (dec_true fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_false fact1169) (dec_true fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_true fact1179)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1180, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact108, Shared03.fact91, Shared03.fact96, Shared03.fact90, Shared03.fact117, Shared03.fact125, Shared03.fact123, Shared03.fact95, Shared03.fact121, Shared03.fact102, Shared03.fact109, Shared03.fact113, Shared03.fact111, Shared03.fact112, Shared03.fact101, Shared03.fact110, Shared03.fact120, Shared03.fact100, Shared03.fact118, Shared03.fact116, Shared03.fact119, Shared03.fact122, Shared03.fact107⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact108) (dec_true Shared03.fact91) (dec_true Shared03.fact96) (dec_true Shared03.fact90) (dec_true Shared03.fact117) (dec_true Shared03.fact125) (dec_true Shared03.fact123) (dec_false Shared03.fact95) (dec_false Shared03.fact121) (dec_false Shared03.fact102) (dec_false Shared03.fact109) (dec_true Shared03.fact113) (dec_false Shared03.fact111) (dec_true Shared03.fact112) (dec_false Shared03.fact101) (dec_true Shared03.fact110) (dec_false Shared03.fact120) (dec_false Shared03.fact100) (dec_false Shared03.fact118) (dec_false Shared03.fact116) (dec_true Shared03.fact119) (dec_false Shared03.fact122) (dec_true Shared03.fact107)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact124, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1181) (dec_false fact1182) (dec_false fact1183) (dec_false fact1184) (dec_true fact1185) (dec_true fact1186) (dec_true fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_true fact1193) (dec_true fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_true fact1203)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1204, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1205) (dec_false fact1206) (dec_false fact1207) (dec_false fact1208) (dec_false fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_true fact1226) (dec_true fact1227)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1228, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1229, fact1230, fact1231, fact1232, fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_false fact1232) (dec_true fact1233) (dec_true fact1234) (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_false fact1246) (dec_false fact1247) (dec_false fact1248) (dec_true fact1249) (dec_true fact1250) (dec_true fact1251)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1252, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1253, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1253) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_true fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_true fact1276) (dec_true fact1277) (dec_true fact1278)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1279, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1280, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1280) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_true fact1287) (dec_true fact1288) (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_true fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_true fact1303) (dec_true fact1304) (dec_true fact1305)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1306, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1307, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1307) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_true fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_true fact1328) (dec_true fact1329) (dec_true fact1330)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1331, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1332, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1332) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_true fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_true fact1344) (dec_false fact1345) (dec_true fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_true fact1354) (dec_true fact1355)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1356, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_true fact1362) (dec_true fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_true fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_true fact1378) (dec_true fact1379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1380, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_true fact1386) (dec_true fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_true fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1404, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared02.fact1132, Shared03.fact1157, Shared01.fact308, Shared01.fact312, Shared03.fact1158, Shared01.fact313, Shared01.fact310, Shared01.fact289, Shared01.fact309, Shared01.fact288, Shared01.fact294, Shared03.fact1153, Shared01.fact298, Shared03.fact1152, Shared01.fact287, Shared01.fact295, Shared01.fact306, Shared01.fact314, Shared01.fact307, Shared01.fact304, fact397, fact399, Shared01.fact291⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared02.fact1132) (dec_true Shared03.fact1157) (dec_false Shared01.fact308) (dec_false Shared01.fact312) (dec_true Shared03.fact1158) (dec_true Shared01.fact313) (dec_true Shared01.fact310) (dec_false Shared01.fact289) (dec_false Shared01.fact309) (dec_false Shared01.fact288) (dec_false Shared01.fact294) (dec_true Shared03.fact1153) (dec_false Shared01.fact298) (dec_true Shared03.fact1152) (dec_false Shared01.fact287) (dec_false Shared01.fact295) (dec_false Shared01.fact306) (dec_false Shared01.fact314) (dec_false Shared01.fact307) (dec_false Shared01.fact304) (dec_true fact397) (dec_true fact399) (dec_true Shared01.fact291)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact1162, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1405, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1405) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_true fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_true fact1419) (dec_false fact1420) (dec_true fact1421) (dec_true fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_true fact1428) (dec_true fact1429) (dec_true fact1430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1431, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1432, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1432) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_true fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_true fact1444) (dec_false fact1445) (dec_true fact1446) (dec_true fact1447) (dec_false fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_true fact1453) (dec_true fact1454) (dec_true fact1455)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1456, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1457, fact1458, fact1459, fact1460, fact1461, fact1463, fact1465, fact1466, fact1468, fact1470, fact1472, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1457) (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_true fact1463) (dec_true fact1465) (dec_false fact1466) (dec_false fact1468) (dec_false fact1470) (dec_false fact1472) (dec_true fact1473) (dec_false fact1474) (dec_true fact1475) (dec_true fact1476) (dec_false fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_true fact1482) (dec_true fact1483) (dec_true fact1485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1486, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1487, fact1488, fact1489, fact1490, fact477, fact1462, fact1464, fact1491, fact1467, fact1469, fact1471, fact485, fact489, fact491, fact493, fact495, fact497, fact1492, fact1493, fact501, fact503, fact505, fact1484⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact477) (dec_true fact1462) (dec_true fact1464) (dec_false fact1491) (dec_false fact1467) (dec_false fact1469) (dec_false fact1471) (dec_true fact485) (dec_false fact489) (dec_true fact491) (dec_true fact493) (dec_false fact495) (dec_false fact497) (dec_false fact1492) (dec_false fact1493) (dec_false fact501) (dec_true fact503) (dec_true fact505) (dec_true fact1484)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact508, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1494) (dec_false fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_true fact1514) (dec_true fact1515) (dec_true fact1516)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1517, realises952⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1518, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1518) (dec_false fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_true fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_true fact1539) (dec_true fact1540) (dec_true fact1541)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1542, realises960⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1543, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1543) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_false fact1556) (dec_true fact1557) (dec_true fact1558) (dec_true fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1567, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1568, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1568) (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_true fact1580) (dec_false fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_false fact1585) (dec_false fact1586) (dec_false fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1592, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_false fact1596) (dec_true fact1597) (dec_false fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_true fact1604) (dec_false fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_true fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1616, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1617, fact1618, fact1619, fact1620, fact1621, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627, fact1628, fact1629, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1617) (dec_false fact1618) (dec_false fact1619) (dec_false fact1620) (dec_true fact1621) (dec_false fact1622) (dec_false fact1623) (dec_false fact1624) (dec_false fact1625) (dec_false fact1626) (dec_false fact1627) (dec_true fact1628) (dec_false fact1629) (dec_true fact1630) (dec_true fact1631) (dec_true fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1640, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared03.fact904, Shared03.fact906, Shared03.fact900, Shared03.fact907, fact1641, fact1642, fact1643, Shared03.fact879, fact1644, Shared03.fact881, Shared03.fact883, Shared03.fact893, Shared03.fact888, Shared03.fact901, Shared03.fact890, Shared03.fact887, Shared03.fact902, Shared03.fact908, Shared03.fact896, Shared03.fact895, Shared03.fact899, Shared03.fact903, fact1645⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared03.fact904) (dec_false Shared03.fact906) (dec_false Shared03.fact900) (dec_false Shared03.fact907) (dec_true fact1641) (dec_true fact1642) (dec_true fact1643) (dec_false Shared03.fact879) (dec_true fact1644) (dec_true Shared03.fact881) (dec_true Shared03.fact883) (dec_true Shared03.fact893) (dec_false Shared03.fact888) (dec_true Shared03.fact901) (dec_true Shared03.fact890) (dec_true Shared03.fact887) (dec_false Shared03.fact902) (dec_false Shared03.fact908) (dec_false Shared03.fact896) (dec_true Shared03.fact895) (dec_true Shared03.fact899) (dec_true Shared03.fact903) (dec_true fact1645)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared03.fact905, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared02.fact389, Shared03.fact867, Shared03.fact848, Shared03.fact872, Shared03.fact854, Shared02.fact393, Shared02.fact387, Shared03.fact832, Shared03.fact855, Shared03.fact833, Shared03.fact853, Shared03.fact837, Shared03.fact830, Shared03.fact836, Shared03.fact834, Shared03.fact886, Shared03.fact851, Shared03.fact847, Shared03.fact840, Shared03.fact857, Shared03.fact842, Shared03.fact858, Shared03.fact910⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared02.fact389) (dec_false Shared03.fact867) (dec_false Shared03.fact848) (dec_false Shared03.fact872) (dec_true Shared03.fact854) (dec_true Shared02.fact393) (dec_true Shared02.fact387) (dec_true Shared03.fact832) (dec_true Shared03.fact855) (dec_true Shared03.fact833) (dec_true Shared03.fact853) (dec_true Shared03.fact837) (dec_false Shared03.fact830) (dec_true Shared03.fact836) (dec_true Shared03.fact834) (dec_true Shared03.fact886) (dec_false Shared03.fact851) (dec_false Shared03.fact847) (dec_false Shared03.fact840) (dec_true Shared03.fact857) (dec_true Shared03.fact842) (dec_true Shared03.fact858) (dec_true Shared03.fact910)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact862, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1646, fact1647, fact1649, fact1653, fact1654, fact1648, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1668, fact1669, fact1670, fact1671, fact1672, fact1673⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1646) (dec_false fact1647) (dec_false fact1649) (dec_false fact1653) (dec_true fact1654) (dec_false fact1648) (dec_false fact1655) (dec_false fact1656) (dec_false fact1657) (dec_false fact1658) (dec_false fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662) (dec_true fact1663) (dec_true fact1664) (dec_false fact1665) (dec_false fact1668) (dec_false fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672) (dec_true fact1673)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1674, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1675, fact1687, fact1689, fact1692, fact1693, fact1688, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1675) (dec_false fact1687) (dec_false fact1689) (dec_false fact1692) (dec_true fact1693) (dec_false fact1688) (dec_false fact1694) (dec_false fact1695) (dec_false fact1696) (dec_false fact1697) (dec_false fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_false fact1704) (dec_false fact1706) (dec_false fact1707) (dec_true fact1708) (dec_true fact1709) (dec_true fact1710) (dec_true fact1711)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1712, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1713, fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1713) (dec_false fact1715) (dec_false fact1716) (dec_false fact1717) (dec_true fact1718) (dec_true fact1719) (dec_true fact1720) (dec_false fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_true fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_true fact1733) (dec_true fact1734) (dec_true fact1735) (dec_true fact1736)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1737, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1738, fact1739, fact1740, fact1741, fact1742, fact1743, fact1744, fact1745, fact1746, fact1747, fact1748, fact1749, fact1750, fact1751, fact1752, fact1753, fact1754, fact1755, fact1756, fact1757, fact1758, fact1759, fact1760⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1738) (dec_false fact1739) (dec_false fact1740) (dec_false fact1741) (dec_true fact1742) (dec_true fact1743) (dec_true fact1744) (dec_true fact1745) (dec_true fact1746) (dec_true fact1747) (dec_true fact1748) (dec_true fact1749) (dec_true fact1750) (dec_true fact1751) (dec_true fact1752) (dec_true fact1753) (dec_false fact1754) (dec_false fact1755) (dec_false fact1756) (dec_true fact1757) (dec_true fact1758) (dec_true fact1759) (dec_true fact1760)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1761, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
