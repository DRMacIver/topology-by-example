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
public import TopologyByExample.Spaces.MetricFan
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
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp8 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp9 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp10 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp11 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp12 := (TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp18 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp20 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))
private noncomputable abbrev sp23 := (OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp24 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp25 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp26 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp30 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp34 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))
private noncomputable abbrev sp35 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp36 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp40 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp41 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp43 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp46 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp47 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp48 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
private noncomputable abbrev sp49 := TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp50 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp51 := (TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)
private noncomputable abbrev sp52 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp53 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)
private noncomputable abbrev sp54 := (TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp55 := TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)
private noncomputable abbrev sp56 := (TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp57 := TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)
private noncomputable abbrev sp58 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp59 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp61 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.MetricFan)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp66 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp69 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp12) :=
  propLogic57 _ _ _ Shared02.fact292 Shared02.fact465 («conditional_rule.sum-t-d» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp12)) :=
  propLogic51 _ _ _ Shared02.fact468 («conditional_rule.sum-t1» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact307 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp12)) :=
  propLogic55 _ _ _ Shared02.fact311 («conditional_rule.sum-t2» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp12) :=
  propLogic57 _ _ _ Shared02.fact304 Shared02.fact452 («conditional_rule.sum-d-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp69) :=
  propLogic4 _ _ Shared02.fact309 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp69)))
private theorem fact6 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic57 _ _ _ fact5 Shared02.fact469 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact463 («conditional_rule.sum-sober» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic55 _ _ _ Shared02.fact288 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact308 («conditional_rule.sum-scott» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact287 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact449 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(CompactSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact297 («conditional_rule.sum-compact» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact457 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(PrespectralSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact286 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact294 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact305 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic55 _ _ _ Shared02.fact312 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Finite (sp12)) :=
  propLogic55 _ _ _ Shared02.fact306 («conditional_rule.sum-finite» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(Countable (sp12)) :=
  propLogic55 _ _ _ Shared02.fact303 («conditional_rule.sum-countable» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(FirstCountableTopology (sp12)) :=
  propLogic51 _ _ _ Shared02.fact456 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(SecondCountableTopology (sp12)) :=
  propLogic51 _ _ _ Shared02.fact461 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(BaireSpace (sp12)) :=
  propLogic51 _ _ _ Shared02.fact438 («conditional_rule.sum-baire» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : T0Space (sp12) :=
  propLogic57 _ _ _ Shared02.fact310 Shared02.fact467 («conditional_rule.sum-t0» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact25 : ∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder := TopologyByExample.OpenLongRay.exists_linearOrder_orderTopology
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem fact26 : T2Space TopologyByExample.OpenLongRay := by
  first
  | infer_instance
  |
    have h56 : (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) → (T2Space TopologyByExample.OpenLongRay) := by
      clear * -
      let X : Type _ := TopologyByExample.OpenLongRay
      intro h1
      first
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := h1) : T2Space TopologyByExample.OpenLongRay)
      | exact («conditional_rule.linearly-orderable-implies-t2» (X := X) (h1 := ⟨inferInstance, h1.choose_spec⟩) : T2Space TopologyByExample.OpenLongRay)
    have h55 : T2Space TopologyByExample.OpenLongRay := propLogic4 (∃ o : LinearOrder TopologyByExample.OpenLongRay, @OrderTopology TopologyByExample.OpenLongRay _ o.toPreorder) (T2Space TopologyByExample.OpenLongRay) fact25 h56
    exact h55
private theorem fact27 : T1Space TopologyByExample.OpenLongRay :=
  propLogic5 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact28 : T1Space (sp68) :=
  propLogic20 _ _ fact27 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact29 : TopologyByExample.TDSpace (sp68) :=
  propLogic5 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp68)))
private theorem fact30 : TopologyByExample.TDSpace (sp52) :=
  propLogic9 _ _ _ Shared02.fact292 Shared03.fact519 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : TopologyByExample.TDSpace (sp23) :=
  propLogic73 _ _ _ fact29 fact30 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty (sp69) := by
  have h66 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h66
  have h67 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h66
    exact (inferInstance))
  let : Nonempty Bool := h67
  have h65 : Nonempty (sp69) := (by
    let I := Bool
    let h_nontrivial := h66
    let h_nonempty := h67
    exact (inferInstance))
  exact h65
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition33 : Nonempty TopologyByExample.NatUpperSpace := by
  have h69 : Nonempty TopologyByExample.NatUpperSpace := inferInstance
  exact h69
private theorem fact34 : ¬(T1Space (sp52)) :=
  have _h68 : Nonempty (sp69) := condition32
  have _h70 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic51 _ _ _ Shared03.fact522 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact35 : ¬(T1Space (sp23)) :=
  propLogic67 _ _ _ fact34 («conditional_rule.sum-t1» (X := (sp68)) (Y := (sp52)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h75 : Nonempty (sp69) := condition32
  have _h76 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic58 _ _ _ Shared02.fact307 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact37 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic67 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (sp52)))
private theorem fact38 : ¬(T2Space (sp52)) :=
  have _h81 : Nonempty (sp69) := condition32
  have _h82 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic55 _ _ _ Shared02.fact311 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact39 : ¬(T2Space (sp23)) :=
  propLogic67 _ _ _ fact38 («conditional_rule.sum-t2» (X := (sp68)) (Y := (sp52)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp52)) :=
  have _h87 : Nonempty (sp69) := condition32
  have _h88 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic51 _ _ _ Shared03.fact172 («conditional_rule.product-d-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact41 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic67 _ _ _ fact40 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (sp52)))
private theorem fact42 : ¬(TopologyByExample.WellFilteredSpace (sp52)) :=
  have _h93 : Nonempty (sp69) := condition32
  have _h94 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic54 _ _ _ _ _ Shared03.fact516 («conditional_rule.product-well-filtered-transfers» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact43 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic67 _ _ _ fact42 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (sp52)))
private theorem fact44 : ¬(TopologyByExample.SoberSpace (sp52)) :=
  have _h99 : Nonempty (sp69) := condition32
  have _h100 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic51 _ _ _ Shared03.fact517 («conditional_rule.product-sober» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact45 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic67 _ _ _ fact44 («conditional_rule.sum-sober» (X := (sp68)) (Y := (sp52)))
private theorem fact46 : ¬(LocallyPathConnectedSpace (sp68)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact47 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic3 _ _ fact46 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp68)))
private theorem fact48 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic65 _ _ _ fact47 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (sp52)))
private theorem fact49 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic7 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp68)))
private theorem fact50 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic65 _ _ _ fact49 («conditional_rule.sum-scott» (X := (sp68)) (Y := (sp52)))
private theorem fact51 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact52 : TopologyByExample.KCSpace (sp68) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ fact26 fact51 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact53 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact54 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic5 _ _ fact53 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact56 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact55 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact57 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic29 _ _ _ fact54 fact56 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic17 _ _ fact57 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact59 : ¬(PrespectralSpace (sp68)) :=
  propLogic0 _ _ _ fact52 fact58 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp68)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic3 _ _ fact59 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp68)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic65 _ _ _ fact60 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (sp52)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic7 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp68)))
private theorem fact63 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic65 _ _ _ fact62 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (sp52)))
private theorem fact64 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact65 : RegularSpace (sp68) :=
  propLogic102 _ _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact66 : CompactSpace (sp68) :=
  propLogic19 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : WeaklyLocallyCompactSpace (sp68) :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp68)))
private theorem fact68 : LocallyCompactSpace (sp68) :=
  propLogic9 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp68)))
private theorem fact69 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic5 _ _ fact68 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp68)))
private theorem fact70 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic9 _ _ _ Shared02.fact301 Shared03.fact158 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact71 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic73 _ _ _ fact69 fact70 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (sp52)))
private theorem fact72 : ¬(CompactSpace (sp52)) :=
  have _h147 : Nonempty (sp69) := condition32
  have _h148 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic55 _ _ _ Shared02.fact297 («conditional_rule.product-compact» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact73 : ¬(CompactSpace (sp23)) :=
  propLogic67 _ _ _ fact72 («conditional_rule.sum-compact» (X := (sp68)) (Y := (sp52)))
private theorem fact74 : LocallyCompactSpace (sp52) :=
  propLogic9 _ _ _ Shared02.fact300 Shared03.fact157 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact75 : LocallyCompactSpace (sp23) :=
  propLogic73 _ _ _ fact68 fact74 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (sp52)))
private theorem fact76 : ¬(PrespectralSpace (sp23)) :=
  propLogic65 _ _ _ fact59 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (sp52)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h159 : Nonempty (sp69) := condition32
  have _h160 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic61 _ _ _ _ _ Shared02.fact294 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact78 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic67 _ _ _ fact77 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (sp52)))
private theorem fact79 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact80 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic17 _ _ fact81 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact83 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic65 _ _ _ fact82 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (sp52)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic65 _ _ _ fact58 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (sp52)))
private theorem fact85 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact86 : ¬(Finite (sp68)) :=
  propLogic18 _ _ fact85 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact87 : ¬(Finite (sp23)) :=
  propLogic65 _ _ _ fact86 («conditional_rule.sum-finite» (X := (sp68)) (Y := (sp52)))
private theorem fact88 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact90 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact91 : ¬(Countable (sp68)) :=
  propLogic18 _ _ fact90 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact92 : ¬(Countable (sp23)) :=
  propLogic65 _ _ _ fact91 («conditional_rule.sum-countable» (X := (sp68)) (Y := (sp52)))
private theorem fact93 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact94 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact95 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic72 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact96 : ¬(FirstCountableTopology (sp68)) :=
  propLogic117 _ _ _ fact27 fact95 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact97 : ¬(FirstCountableTopology (sp23)) :=
  propLogic65 _ _ _ fact96 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (sp52)))
private theorem fact98 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact89 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(SecondCountableTopology (sp68)) :=
  propLogic17 _ _ fact98 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact100 : ¬(SecondCountableTopology (sp23)) :=
  propLogic65 _ _ _ fact99 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (sp52)))
private theorem fact101 : ¬(BaireSpace (sp52)) :=
  have _h201 : Nonempty (sp69) := condition32
  have _h202 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic88 _ _ _ _ _ _ _ Shared03.fact487 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact102 : ¬(BaireSpace (sp23)) :=
  propLogic67 _ _ _ fact101 («conditional_rule.sum-baire» (X := (sp68)) (Y := (sp52)))
private theorem fact103 : T0Space TopologyByExample.OpenLongRay :=
  propLogic5 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact104 : T0Space (sp68) :=
  propLogic20 _ _ fact103 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact105 : T0Space (sp52) :=
  propLogic9 _ _ _ Shared02.fact310 Shared03.fact215 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact106 : T0Space (sp23) :=
  propLogic73 _ _ _ fact104 fact105 («conditional_rule.sum-t0» (X := (sp68)) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition107 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h216 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h216
private theorem fact108 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h215 : Nonempty (sp69) := condition32
  have _h217 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic66 _ _ _ Shared03.fact16 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact109 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic75 _ _ _ fact108 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact110 : ¬(T2Space (sp44)) :=
  have _h222 : Nonempty (sp69) := condition32
  have _h223 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic67 _ _ _ Shared03.fact23 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : ¬(T2Space (sp20)) :=
  propLogic75 _ _ _ fact110 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact112 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  have _h228 : Nonempty (sp69) := condition32
  have _h229 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic71 _ _ _ _ _ Shared03.fact15 («conditional_rule.product-well-filtered-transfers» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic75 _ _ _ fact112 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact114 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  have _h234 : Nonempty (sp69) := condition32
  have _h235 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic67 _ _ _ Shared03.fact20 («conditional_rule.product-sober» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic75 _ _ _ fact114 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact116 : ¬(AlexandrovDiscrete (sp44)) :=
  have _h240 : Nonempty (sp69) := condition32
  have _h241 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic67 _ _ _ Shared03.fact1 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic75 _ _ _ fact116 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact118 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  have _h246 : Nonempty (sp69) := condition32
  have _h247 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic71 _ _ _ _ _ Shared03.fact18 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic75 _ _ _ fact118 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact120 : ¬(TopologyByExample.BSpace (sp44)) :=
  have _h252 : Nonempty (sp69) := condition32
  have _h253 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic67 _ _ _ Shared03.fact3 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic75 _ _ _ fact120 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact122 : ¬(TopologyByExample.CSpace (sp44)) :=
  have _h258 : Nonempty (sp69) := condition32
  have _h259 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic67 _ _ _ Shared03.fact2 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic75 _ _ _ fact122 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact124 : ¬(CompactSpace (sp44)) :=
  have _h264 : Nonempty (sp69) := condition32
  have _h265 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic65 _ _ _ Shared02.fact297 («conditional_rule.product-compact» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(CompactSpace (sp20)) :=
  propLogic75 _ _ _ fact124 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact126 : LocallyCompactSpace (sp44) :=
  propLogic10 _ _ _ Shared02.fact300 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : LocallyCompactSpace (sp20) :=
  propLogic76 _ _ _ Shared03.fact634 fact126 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact128 : ¬(PrespectralSpace (sp44)) :=
  have _h274 : Nonempty (sp69) := condition32
  have _h275 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic65 _ _ _ Shared02.fact286 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : ¬(PrespectralSpace (sp20)) :=
  propLogic75 _ _ _ fact128 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact130 : ¬(TopologyByExample.CoherentSpace (sp44)) :=
  have _h280 : Nonempty (sp69) := condition32
  have _h281 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic70 _ _ _ _ _ Shared02.fact294 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic75 _ _ _ fact130 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact132 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  have _h286 : Nonempty (sp69) := condition32
  have _h287 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic65 _ _ _ Shared02.fact305 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic75 _ _ _ fact132 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact134 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h292 : Nonempty (sp69) := condition32
  have _h293 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic67 _ _ _ Shared03.fact25 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic75 _ _ _ fact134 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact136 : ¬(Finite (sp44)) :=
  have _h298 : Nonempty (sp69) := condition32
  have _h299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic67 _ _ _ Shared03.fact14 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(Finite (sp20)) :=
  propLogic75 _ _ _ fact136 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact138 : ¬(Countable (sp44)) :=
  have _h304 : Nonempty (sp69) := condition32
  have _h305 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic65 _ _ _ Shared02.fact303 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(Countable (sp20)) :=
  propLogic75 _ _ _ fact138 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact140 : ¬(FirstCountableTopology (sp44)) :=
  have _h310 : Nonempty (sp69) := condition32
  propLogic17 _ _ Shared03.fact0 («conditional_rule.product-first-countable-second-factor» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(FirstCountableTopology (sp20)) :=
  propLogic75 _ _ _ fact140 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact142 : ¬(SecondCountableTopology (sp44)) :=
  have _h315 : Nonempty (sp69) := condition32
  propLogic17 _ _ Shared03.fact19 («conditional_rule.product-second-countable-second-factor» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(SecondCountableTopology (sp20)) :=
  propLogic75 _ _ _ fact142 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact144 : ¬(BaireSpace (sp44)) :=
  have _h320 : Nonempty (sp69) := condition32
  have _h321 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition107
  propLogic69 _ _ _ _ _ _ _ Shared03.fact4 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(BaireSpace (sp20)) :=
  propLogic75 _ _ _ fact144 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact146 : TopologyByExample.TDSpace (sp44) :=
  propLogic10 _ _ _ Shared02.fact292 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : T1Space (sp44) :=
  propLogic10 _ _ _ Shared02.fact291 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact148 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact149 : T1Space TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact150 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact149 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact151 : TopologyByExample.TDSpace (sp62) :=
  propLogic57 _ _ _ Shared03.fact67 fact150 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact152 : T1Space (sp62) :=
  propLogic57 _ _ _ Shared03.fact63 fact149 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact153 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact154 : TopologyByExample.KCSpace (sp62) :=
  propLogic57 _ _ _ Shared03.fact53 fact153 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact155 : T2Space (sp62) :=
  propLogic57 _ _ _ Shared03.fact52 fact148 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact156 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact149 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact157 : TopologyByExample.DSpace (sp62) :=
  propLogic57 _ _ _ Shared03.fact64 fact156 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact158 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact153 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact159 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic57 _ _ _ Shared03.fact69 fact158 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact148 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact161 : TopologyByExample.SoberSpace (sp62) :=
  propLogic57 _ _ _ Shared03.fact61 fact160 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact162 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic55 _ _ _ Shared03.fact42 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact163 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact68 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact164 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact46 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact165 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact45 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact166 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact62 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact167 : ¬(CompactSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact58 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact168 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact59 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact169 : ¬(PrespectralSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact60 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact170 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact153 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact171 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic57 _ _ _ Shared03.fact54 fact170 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact172 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic55 _ _ _ Shared03.fact66 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact173 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact174 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact173 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact175 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact174 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact176 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact175 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact177 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic51 _ _ _ fact176 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact178 : ¬(Finite (sp62)) :=
  propLogic55 _ _ _ Shared03.fact65 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact179 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact180 : Countable (sp62) :=
  propLogic57 _ _ _ Shared03.fact43 fact179 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact181 : ¬(FirstCountableTopology (sp62)) :=
  propLogic55 _ _ _ Shared03.fact41 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact182 : ¬(SecondCountableTopology (sp62)) :=
  propLogic55 _ _ _ Shared03.fact44 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact183 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact184 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic50 _ _ _ _ fact179 fact149 fact183 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition185 : Nonempty TopologyByExample.KirchSpace := by
  have h396 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h396
private theorem fact186 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h397 : Nonempty TopologyByExample.KirchSpace := condition185
  propLogic3 _ _ fact184 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact187 : ¬(BaireSpace (sp62)) :=
  propLogic51 _ _ _ fact186 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact188 : T0Space TopologyByExample.KirchSpace :=
  propLogic5 _ _ fact149 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact189 : T0Space (sp62) :=
  propLogic57 _ _ _ Shared03.fact50 fact188 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact190 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact886 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact191 : ¬(T1Space (sp27)) :=
  propLogic67 _ _ _ Shared00.fact889 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact192 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact882 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact193 : ¬(T2Space (sp27)) :=
  propLogic67 _ _ _ Shared00.fact890 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact194 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact880 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact195 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact891 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact196 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact884 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact197 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic65 _ _ _ Shared01.fact397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact198 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic65 _ _ _ Shared01.fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact199 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic65 _ _ _ Shared01.fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact200 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic65 _ _ _ Shared01.fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact201 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic73 _ _ _ Shared02.fact1069 Shared00.fact879 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact202 : ¬(CompactSpace (sp27)) :=
  propLogic65 _ _ _ Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact203 : LocallyCompactSpace (sp27) :=
  propLogic73 _ _ _ Shared02.fact1068 Shared00.fact883 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact204 : ¬(PrespectralSpace (sp27)) :=
  propLogic65 _ _ _ Shared01.fact403 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact205 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact875 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact206 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic65 _ _ _ Shared01.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact207 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic65 _ _ _ Shared01.fact402 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact208 : ¬(Finite (sp27)) :=
  propLogic65 _ _ _ Shared01.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact209 : ¬(Countable (sp27)) :=
  propLogic65 _ _ _ Shared01.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact210 : FirstCountableTopology (sp27) :=
  propLogic73 _ _ _ Shared02.fact1077 Shared00.fact881 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact211 : ¬(SecondCountableTopology (sp27)) :=
  propLogic65 _ _ _ Shared02.fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact212 : ¬(BaireSpace (sp27)) :=
  propLogic67 _ _ _ Shared00.fact874 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact213 : T0Space (sp27) :=
  propLogic73 _ _ _ Shared02.fact1094 Shared00.fact887 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact214 : TopologyByExample.TDSpace (sp39) :=
  propLogic73 _ _ _ Shared01.fact405 Shared03.fact743 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact215 : ¬(T1Space (sp39)) :=
  propLogic67 _ _ _ Shared03.fact746 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact216 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic67 _ _ _ Shared03.fact735 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact217 : ¬(T2Space (sp39)) :=
  propLogic67 _ _ _ Shared03.fact748 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact218 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic67 _ _ _ Shared03.fact728 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact219 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic67 _ _ _ Shared03.fact749 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact220 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic67 _ _ _ Shared03.fact742 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact221 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic65 _ _ _ Shared01.fact397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact222 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact223 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact224 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact225 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic73 _ _ _ Shared02.fact1069 Shared03.fact722 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact226 : ¬(CompactSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact227 : LocallyCompactSpace (sp39) :=
  propLogic73 _ _ _ Shared02.fact1068 Shared03.fact736 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact228 : ¬(PrespectralSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact403 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact229 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic67 _ _ _ Shared03.fact716 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact230 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact231 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic65 _ _ _ Shared01.fact402 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact232 : ¬(Finite (sp39)) :=
  propLogic65 _ _ _ Shared01.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact233 : ¬(Countable (sp39)) :=
  propLogic65 _ _ _ Shared01.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact234 : FirstCountableTopology (sp39) :=
  propLogic73 _ _ _ Shared02.fact1077 Shared03.fact733 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact235 : ¬(SecondCountableTopology (sp39)) :=
  propLogic65 _ _ _ Shared02.fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact236 : ¬(BaireSpace (sp39)) :=
  propLogic67 _ _ _ Shared03.fact710 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact237 : T0Space (sp39) :=
  propLogic73 _ _ _ Shared02.fact1094 Shared03.fact745 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))
private theorem fact238 : TopologyByExample.TDSpace (sp34) :=
  propLogic76 _ _ _ Shared01.fact405 Shared01.fact748 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact239 : ¬(T1Space (sp34)) :=
  propLogic75 _ _ _ Shared01.fact751 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact240 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic75 _ _ _ Shared01.fact738 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact241 : ¬(T2Space (sp34)) :=
  propLogic75 _ _ _ Shared01.fact752 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact242 : TopologyByExample.DSpace TopologyByExample.LongRay :=
  propLogic5 _ _ Shared02.fact1093 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact243 : TopologyByExample.DSpace (sp34) :=
  propLogic76 _ _ _ fact242 Shared01.fact734 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact244 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic75 _ _ _ Shared01.fact753 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact245 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic75 _ _ _ Shared01.fact745 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact246 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic77 _ _ _ Shared01.fact397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact247 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic77 _ _ _ Shared01.fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact248 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic77 _ _ _ Shared01.fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact249 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic77 _ _ _ Shared01.fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact250 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic76 _ _ _ Shared02.fact1069 Shared01.fact730 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact251 : ¬(CompactSpace (sp34)) :=
  propLogic77 _ _ _ Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact252 : LocallyCompactSpace (sp34) :=
  propLogic76 _ _ _ Shared02.fact1068 Shared01.fact739 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact253 : ¬(PrespectralSpace (sp34)) :=
  propLogic77 _ _ _ Shared01.fact403 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact254 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic75 _ _ _ Shared01.fact724 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact255 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic77 _ _ _ Shared01.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact256 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic77 _ _ _ Shared01.fact402 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact257 : ¬(Finite (sp34)) :=
  propLogic77 _ _ _ Shared01.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact258 : ¬(Countable (sp34)) :=
  propLogic77 _ _ _ Shared01.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact259 : FirstCountableTopology (sp34) :=
  propLogic76 _ _ _ Shared02.fact1077 Shared01.fact737 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact260 : ¬(SecondCountableTopology (sp34)) :=
  propLogic77 _ _ _ Shared02.fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact261 : ¬(BaireSpace (sp34)) :=
  propLogic75 _ _ _ Shared01.fact721 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact262 : T0Space (sp34) :=
  propLogic76 _ _ _ Shared02.fact1094 Shared01.fact749 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact263 : TopologyByExample.TDSpace (sp40) :=
  propLogic76 _ _ _ Shared01.fact405 Shared01.fact710 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact264 : T1Space (sp40) :=
  propLogic76 _ _ _ Shared02.fact1093 Shared01.fact713 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact265 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact701 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact266 : ¬(T2Space (sp40)) :=
  propLogic75 _ _ _ Shared01.fact715 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact267 : TopologyByExample.DSpace (sp40) :=
  propLogic76 _ _ _ fact242 Shared01.fact694 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact268 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact716 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact269 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact708 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact270 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic77 _ _ _ Shared01.fact397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact271 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact272 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact273 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact274 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic76 _ _ _ Shared02.fact1069 Shared01.fact690 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact275 : ¬(CompactSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact276 : LocallyCompactSpace (sp40) :=
  propLogic76 _ _ _ Shared02.fact1068 Shared01.fact702 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact277 : ¬(PrespectralSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact403 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact278 : ¬(TopologyByExample.CoherentSpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact683 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact279 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact280 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic77 _ _ _ Shared01.fact402 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact281 : ¬(Finite (sp40)) :=
  propLogic77 _ _ _ Shared01.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact282 : ¬(Countable (sp40)) :=
  propLogic77 _ _ _ Shared01.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact283 : FirstCountableTopology (sp40) :=
  propLogic76 _ _ _ Shared02.fact1077 Shared01.fact699 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact284 : ¬(SecondCountableTopology (sp40)) :=
  propLogic77 _ _ _ Shared02.fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact285 : ¬(BaireSpace (sp40)) :=
  propLogic75 _ _ _ Shared01.fact680 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact286 : T0Space (sp40) :=
  propLogic76 _ _ _ Shared02.fact1094 Shared01.fact712 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact287 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic31 _ _ fact190 («conditional_rule.open-extension-t-d» (X := (sp27)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition288 : Nonempty TopologyByExample.LongRay := by
  have h602 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h602
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition289 : Nonempty (sp27) := by
  have h603 : Nonempty TopologyByExample.LongRay := condition288
  let : Nonempty TopologyByExample.LongRay := h603
  have h601 : Nonempty (sp27) := inferInstance
  exact h601
private theorem fact290 : ¬(T1Space (sp8)) :=
  have _h604 : Nonempty (sp27) := condition289
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp27)))
private theorem fact291 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h607 : Nonempty (sp27) := condition289
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp27)))
private theorem fact292 : ¬(T2Space (sp8)) :=
  have _h610 : Nonempty (sp27) := condition289
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp27)))
private theorem fact293 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic31 _ _ fact194 («conditional_rule.open-extension-d-space» (X := (sp27)))
private theorem fact294 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic31 _ _ fact195 («conditional_rule.open-extension-well-filtered» (X := (sp27)))
private theorem fact295 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic31 _ _ fact196 («conditional_rule.open-extension-sober» (X := (sp27)))
private theorem fact296 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic31 _ _ fact197 («conditional_rule.open-extension-alexandrov» (X := (sp27)))
private theorem fact297 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic31 _ _ fact198 («conditional_rule.open-extension-scott» (X := (sp27)))
private theorem fact298 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic31 _ _ fact199 («conditional_rule.open-extension-b-space» (X := (sp27)))
private theorem fact299 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic31 _ _ fact200 («conditional_rule.open-extension-c-space» (X := (sp27)))
private theorem fact300 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic6 _ _ fact201 («conditional_rule.open-extension-core-compact» (X := (sp27)))
private theorem fact301 : CompactSpace (sp8) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp27)))
private theorem fact302 : LocallyCompactSpace (sp8) :=
  propLogic6 _ _ fact203 («conditional_rule.open-extension-locally-compact» (X := (sp27)))
private theorem fact303 : ¬(PrespectralSpace (sp8)) :=
  propLogic31 _ _ fact204 («conditional_rule.open-extension-compact-open-basis» (X := (sp27)))
private theorem fact304 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic31 _ _ fact205 («conditional_rule.open-extension-coherent» (X := (sp27)))
private theorem fact305 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic31 _ _ fact206 («conditional_rule.open-extension-noetherian» (X := (sp27)))
private theorem fact306 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h639 : Nonempty (sp27) := condition289
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact307 : ¬(Finite (sp8)) :=
  propLogic31 _ _ fact208 («conditional_rule.open-extension-finite» (X := (sp27)))
private theorem fact308 : ¬(Countable (sp8)) :=
  propLogic31 _ _ fact209 («conditional_rule.open-extension-countable» (X := (sp27)))
private theorem fact309 : FirstCountableTopology (sp8) :=
  propLogic6 _ _ fact210 («conditional_rule.open-extension-first-countable» (X := (sp27)))
private theorem fact310 : ¬(SecondCountableTopology (sp8)) :=
  propLogic31 _ _ fact211 («conditional_rule.open-extension-second-countable» (X := (sp27)))
private theorem fact311 : ¬(BaireSpace (sp8)) :=
  propLogic31 _ _ fact212 («conditional_rule.open-extension-baire» (X := (sp27)))
private theorem fact312 : T0Space (sp8) :=
  propLogic6 _ _ fact213 («conditional_rule.open-extension-t0» (X := (sp27)))
private theorem fact313 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic51 _ _ _ Shared03.fact1008 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact314 : ¬(T1Space (sp61)) :=
  propLogic51 _ _ _ Shared01.fact912 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact315 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic51 _ _ _ Shared01.fact909 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact316 : ¬(T2Space (sp61)) :=
  propLogic51 _ _ _ Shared01.fact913 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact317 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic51 _ _ _ Shared03.fact377 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact318 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic51 _ _ _ Shared03.fact420 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact319 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic51 _ _ _ Shared03.fact421 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact320 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic55 _ _ _ Shared01.fact397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact321 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic55 _ _ _ Shared01.fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact322 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic55 _ _ _ Shared01.fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact323 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic55 _ _ _ Shared01.fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact324 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic57 _ _ _ Shared02.fact1069 Shared03.fact997 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact325 : ¬(CompactSpace (sp61)) :=
  propLogic55 _ _ _ Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact326 : LocallyCompactSpace (sp61) :=
  propLogic57 _ _ _ Shared02.fact1068 Shared03.fact996 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact327 : ¬(PrespectralSpace (sp61)) :=
  propLogic55 _ _ _ Shared01.fact403 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact328 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic57 _ _ _ Shared02.fact1059 Shared03.fact988 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact329 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic55 _ _ _ Shared01.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact330 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic55 _ _ _ Shared01.fact402 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact331 : ¬(Finite (sp61)) :=
  propLogic55 _ _ _ Shared01.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact332 : ¬(Countable (sp61)) :=
  propLogic55 _ _ _ Shared01.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact333 : FirstCountableTopology (sp61) :=
  propLogic57 _ _ _ Shared02.fact1077 Shared03.fact381 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact334 : ¬(SecondCountableTopology (sp61)) :=
  propLogic55 _ _ _ Shared02.fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact335 : ¬(BaireSpace (sp61)) :=
  propLogic51 _ _ _ Shared03.fact984 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact336 : T0Space (sp61) :=
  propLogic57 _ _ _ Shared02.fact1094 Shared03.fact419 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact337 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic75 _ _ _ Shared02.fact694 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact338 : ¬(T1Space (sp43)) :=
  propLogic75 _ _ _ Shared02.fact698 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact339 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic75 _ _ _ Shared02.fact687 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact340 : ¬(T2Space (sp43)) :=
  propLogic75 _ _ _ Shared02.fact700 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact341 : TopologyByExample.DSpace (sp43) :=
  propLogic76 _ _ _ fact242 Shared02.fact676 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact342 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic75 _ _ _ Shared02.fact701 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact343 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic75 _ _ _ Shared02.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact344 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic77 _ _ _ Shared01.fact397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact345 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic77 _ _ _ Shared01.fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact346 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic77 _ _ _ Shared01.fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact347 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic77 _ _ _ Shared01.fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact348 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic76 _ _ _ Shared02.fact1069 Shared02.fact673 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact349 : ¬(CompactSpace (sp43)) :=
  propLogic77 _ _ _ Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact350 : LocallyCompactSpace (sp43) :=
  propLogic76 _ _ _ Shared02.fact1068 Shared02.fact688 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact351 : ¬(PrespectralSpace (sp43)) :=
  propLogic77 _ _ _ Shared01.fact403 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact352 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic76 _ _ _ Shared02.fact1059 Shared02.fact666 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact353 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic77 _ _ _ Shared01.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact354 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic77 _ _ _ Shared01.fact402 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact355 : ¬(Finite (sp43)) :=
  propLogic77 _ _ _ Shared01.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact356 : ¬(Countable (sp43)) :=
  propLogic77 _ _ _ Shared01.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact357 : FirstCountableTopology (sp43) :=
  propLogic76 _ _ _ Shared02.fact1077 Shared02.fact685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact358 : ¬(SecondCountableTopology (sp43)) :=
  propLogic77 _ _ _ Shared02.fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact359 : ¬(BaireSpace (sp43)) :=
  propLogic75 _ _ _ Shared02.fact662 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact360 : T0Space (sp43) :=
  propLogic76 _ _ _ Shared02.fact1094 Shared02.fact696 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact361 : TopologyByExample.TDSpace (sp48) :=
  propLogic57 _ _ _ Shared01.fact405 Shared00.fact469 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact362 : ¬(T1Space (sp48)) :=
  propLogic51 _ _ _ Shared00.fact472 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact363 : ¬(TopologyByExample.KCSpace (sp48)) :=
  propLogic51 _ _ _ Shared00.fact462 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact364 : ¬(T2Space (sp48)) :=
  propLogic51 _ _ _ Shared00.fact473 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact365 : TopologyByExample.DSpace (sp48) :=
  propLogic57 _ _ _ fact242 Shared00.fact454 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact366 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic51 _ _ _ Shared00.fact474 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact367 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic51 _ _ _ Shared00.fact468 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact368 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic55 _ _ _ Shared01.fact397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact369 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic55 _ _ _ Shared01.fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact370 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic55 _ _ _ Shared01.fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact371 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic55 _ _ _ Shared01.fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact372 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact1069 Shared00.fact452 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact373 : ¬(CompactSpace (sp48)) :=
  propLogic55 _ _ _ Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact374 : LocallyCompactSpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact1068 Shared00.fact463 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact375 : ¬(PrespectralSpace (sp48)) :=
  propLogic55 _ _ _ Shared01.fact403 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact376 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic57 _ _ _ Shared02.fact1059 Shared00.fact447 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact377 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic55 _ _ _ Shared01.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact378 : ¬(ZeroDimensionalSpace (sp48)) :=
  propLogic55 _ _ _ Shared01.fact402 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact379 : ¬(Finite (sp48)) :=
  propLogic55 _ _ _ Shared01.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact380 : ¬(Countable (sp48)) :=
  propLogic55 _ _ _ Shared01.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact381 : FirstCountableTopology (sp48) :=
  propLogic57 _ _ _ Shared02.fact1077 Shared00.fact461 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact382 : ¬(SecondCountableTopology (sp48)) :=
  propLogic55 _ _ _ Shared02.fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact383 : ¬(BaireSpace (sp48)) :=
  propLogic51 _ _ _ Shared00.fact443 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact384 : T0Space (sp48) :=
  propLogic57 _ _ _ Shared02.fact1094 Shared00.fact471 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact385 : TopologyByExample.TDSpace (sp67) :=
  propLogic73 _ _ _ Shared01.fact405 Shared03.fact653 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact386 : T1Space (sp67) :=
  propLogic73 _ _ _ Shared02.fact1093 Shared03.fact609 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact387 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic67 _ _ _ Shared03.fact650 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact388 : ¬(T2Space (sp67)) :=
  propLogic67 _ _ _ Shared03.fact665 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact389 : TopologyByExample.DSpace (sp67) :=
  propLogic73 _ _ _ fact242 Shared03.fact610 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact390 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic67 _ _ _ Shared03.fact611 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact391 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic67 _ _ _ Shared03.fact612 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact392 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic67 _ _ _ Shared03.fact605 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact393 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic67 _ _ _ Shared03.fact654 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact394 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic67 _ _ _ Shared03.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact395 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic67 _ _ _ Shared03.fact613 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact396 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic73 _ _ _ Shared02.fact1069 Shared03.fact633 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact397 : ¬(CompactSpace (sp67)) :=
  propLogic65 _ _ _ Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact398 : LocallyCompactSpace (sp67) :=
  propLogic73 _ _ _ Shared02.fact1068 Shared03.fact632 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact399 : ¬(PrespectralSpace (sp67)) :=
  propLogic65 _ _ _ Shared01.fact403 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact400 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic73 _ _ _ Shared02.fact1059 Shared01.fact200 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact401 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic65 _ _ _ Shared01.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact402 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic67 _ _ _ Shared03.fact670 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact403 : ¬(Finite (sp67)) :=
  propLogic67 _ _ _ Shared03.fact646 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact404 : ¬(Countable (sp67)) :=
  propLogic65 _ _ _ Shared01.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact405 : FirstCountableTopology (sp67) :=
  propLogic73 _ _ _ Shared02.fact1077 Shared02.fact682 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact406 : ¬(SecondCountableTopology (sp67)) :=
  propLogic65 _ _ _ Shared02.fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact407 : ¬(BaireSpace (sp67)) :=
  propLogic67 _ _ _ Shared03.fact619 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact408 : T0Space (sp67) :=
  propLogic73 _ _ _ Shared02.fact1094 Shared03.fact661 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact409 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic31 _ _ fact313 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition410 : Nonempty (sp61) := by
  have h849 : Nonempty TopologyByExample.LongRay := condition288
  let : Nonempty TopologyByExample.LongRay := h849
  have h848 : Nonempty (sp61) := inferInstance
  exact h848
private theorem fact411 : ¬(T1Space (sp37)) :=
  have _h850 : Nonempty (sp61) := condition410
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact412 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h853 : Nonempty (sp61) := condition410
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact413 : ¬(T2Space (sp37)) :=
  have _h856 : Nonempty (sp61) := condition410
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact414 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic31 _ _ fact317 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact415 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic31 _ _ fact318 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact416 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic31 _ _ fact319 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact417 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic31 _ _ fact320 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact418 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic31 _ _ fact321 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact419 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic31 _ _ fact322 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact420 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic31 _ _ fact323 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact421 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic6 _ _ fact324 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact422 : CompactSpace (sp37) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact423 : LocallyCompactSpace (sp37) :=
  propLogic6 _ _ fact326 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact424 : ¬(PrespectralSpace (sp37)) :=
  propLogic31 _ _ fact327 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact425 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic6 _ _ fact328 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact426 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic31 _ _ fact329 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact427 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h885 : Nonempty (sp61) := condition410
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact428 : ¬(Finite (sp37)) :=
  propLogic31 _ _ fact331 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact429 : ¬(Countable (sp37)) :=
  propLogic31 _ _ fact332 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact430 : FirstCountableTopology (sp37) :=
  propLogic6 _ _ fact333 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact431 : ¬(SecondCountableTopology (sp37)) :=
  propLogic31 _ _ fact334 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact432 : ¬(BaireSpace (sp37)) :=
  propLogic31 _ _ fact335 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact433 : T0Space (sp37) :=
  propLogic6 _ _ fact336 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact434 : TopologyByExample.TDSpace (sp49) :=
  propLogic6 _ _ fact385 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition435 : Nonempty (sp67) := by
  have h903 : Nonempty TopologyByExample.LongRay := condition288
  let : Nonempty TopologyByExample.LongRay := h903
  have h902 : Nonempty (sp67) := inferInstance
  exact h902
private theorem fact436 : ¬(T1Space (sp49)) :=
  have _h904 : Nonempty (sp67) := condition435
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact437 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h907 : Nonempty (sp67) := condition435
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact438 : ¬(T2Space (sp49)) :=
  have _h910 : Nonempty (sp67) := condition435
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact439 : TopologyByExample.DSpace (sp49) :=
  propLogic6 _ _ fact389 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact440 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic31 _ _ fact390 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact441 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic31 _ _ fact391 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact442 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic31 _ _ fact392 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact443 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic31 _ _ fact393 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact444 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic31 _ _ fact394 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact445 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic31 _ _ fact395 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact446 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic6 _ _ fact396 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact447 : CompactSpace (sp49) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact448 : LocallyCompactSpace (sp49) :=
  propLogic6 _ _ fact398 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact449 : ¬(PrespectralSpace (sp49)) :=
  propLogic31 _ _ fact399 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact450 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic6 _ _ fact400 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact451 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic31 _ _ fact401 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact452 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h939 : Nonempty (sp67) := condition435
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact453 : ¬(Finite (sp49)) :=
  propLogic31 _ _ fact403 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact454 : ¬(Countable (sp49)) :=
  propLogic31 _ _ fact404 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact455 : FirstCountableTopology (sp49) :=
  propLogic6 _ _ fact405 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact456 : ¬(SecondCountableTopology (sp49)) :=
  propLogic31 _ _ fact406 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact457 : ¬(BaireSpace (sp49)) :=
  propLogic31 _ _ fact407 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact458 : T0Space (sp49) :=
  propLogic6 _ _ fact408 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact459 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h954 : Nonempty (sp69) := condition32
  have _h955 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic55 _ _ _ Shared02.fact288 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact460 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h958 : Nonempty (sp69) := condition32
  have _h959 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic56 _ _ _ _ _ Shared02.fact308 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact461 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h962 : Nonempty (sp69) := condition32
  have _h963 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic55 _ _ _ Shared02.fact287 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact462 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h966 : Nonempty (sp69) := condition32
  have _h967 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic55 _ _ _ Shared02.fact293 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact463 : ¬(PrespectralSpace (sp52)) :=
  have _h970 : Nonempty (sp69) := condition32
  have _h971 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic55 _ _ _ Shared02.fact286 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact464 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h974 : Nonempty (sp69) := condition32
  have _h975 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic55 _ _ _ Shared02.fact305 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact465 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h978 : Nonempty (sp69) := condition32
  have _h979 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic55 _ _ _ Shared02.fact312 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact466 : ¬(Finite (sp52)) :=
  have _h982 : Nonempty (sp69) := condition32
  have _h983 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic55 _ _ _ Shared02.fact306 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact467 : ¬(Countable (sp52)) :=
  have _h986 : Nonempty (sp69) := condition32
  have _h987 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic55 _ _ _ Shared02.fact303 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact468 : FirstCountableTopology (sp69) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact469 : FirstCountableTopology (sp52) :=
  propLogic9 _ _ _ fact468 Shared03.fact505 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact470 : SecondCountableTopology (sp69) :=
  have h994 : Finite Bool := inferInstance
  let : Finite Bool := h994
  have h995 : Countable Bool := (by
    let I := Bool
    let h_finite := h994
    exact (inferInstance))
  let : Countable Bool := h995
  (by
    let I := Bool
    let h_finite := h994
    let h_countable := h995
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact471 : SecondCountableTopology (sp52) :=
  propLogic9 _ _ _ fact470 Shared03.fact514 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact472 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact694 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact473 : ¬(T1Space (sp30)) :=
  propLogic75 _ _ _ Shared02.fact698 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact474 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact307 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact475 : ¬(T2Space (sp30)) :=
  propLogic77 _ _ _ Shared02.fact311 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact476 : TopologyByExample.DSpace (sp30) :=
  propLogic76 _ _ _ Shared02.fact304 Shared02.fact676 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact477 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact701 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact478 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact693 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact479 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic77 _ _ _ Shared02.fact288 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact480 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact308 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact481 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact287 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact482 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact293 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact483 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic76 _ _ _ Shared02.fact301 Shared02.fact673 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact484 : ¬(CompactSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact297 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact485 : LocallyCompactSpace (sp30) :=
  propLogic76 _ _ _ Shared02.fact300 Shared02.fact688 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact486 : ¬(PrespectralSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact286 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact487 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact294 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact488 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact305 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact489 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic77 _ _ _ Shared02.fact312 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact490 : ¬(Finite (sp30)) :=
  propLogic77 _ _ _ Shared02.fact306 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact491 : ¬(Countable (sp30)) :=
  propLogic77 _ _ _ Shared02.fact303 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact492 : FirstCountableTopology (sp30) :=
  propLogic76 _ _ _ fact468 Shared02.fact685 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact493 : SecondCountableTopology (sp30) :=
  propLogic76 _ _ _ fact470 Shared02.fact692 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact494 : ¬(BaireSpace (sp30)) :=
  propLogic75 _ _ _ Shared02.fact662 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact495 : T0Space (sp30) :=
  propLogic76 _ _ _ Shared02.fact310 Shared02.fact696 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact496 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic77 _ _ _ Shared03.fact116 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact497 : ¬(T1Space (sp6)) :=
  propLogic77 _ _ _ Shared02.fact697 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact498 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic77 _ _ _ Shared02.fact917 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact499 : ¬(T2Space (sp6)) :=
  propLogic77 _ _ _ Shared02.fact931 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact500 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact500 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact501 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic75 _ _ _ fact500 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact502 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact526 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact503 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic75 _ _ _ fact502 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact504 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact518 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact505 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic75 _ _ _ fact504 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact506 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic77 _ _ _ Shared03.fact117 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact507 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact513 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact508 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic75 _ _ _ fact507 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact509 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact486 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact510 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic75 _ _ _ fact509 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact511 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact489 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact512 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic75 _ _ _ fact511 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact513 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact151 Shared03.fact497 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact514 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact148 fact513 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact515 : ¬(CompactSpace (sp25)) :=
  propLogic77 _ _ _ Shared03.fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact516 : ¬(CompactSpace (sp6)) :=
  propLogic75 _ _ _ fact515 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact517 : LocallyCompactSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact150 Shared03.fact509 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact518 : LocallyCompactSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact147 fact517 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact519 : PrespectralSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact262 Shared03.fact496 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact520 : PrespectralSpace (sp6) :=
  propLogic76 _ _ _ Shared03.fact790 fact519 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact521 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact490 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact522 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic75 _ _ _ fact521 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact523 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic77 _ _ _ Shared03.fact192 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact524 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic75 _ _ _ fact523 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact525 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic77 _ _ _ Shared02.fact935 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact526 : ¬(Finite (sp6)) :=
  propLogic77 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact527 : ¬(Countable (sp25)) :=
  propLogic75 _ _ _ Shared03.fact499 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact528 : ¬(Countable (sp6)) :=
  propLogic75 _ _ _ fact527 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact529 : FirstCountableTopology (sp25) :=
  propLogic76 _ _ _ Shared03.fact266 Shared03.fact506 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact530 : FirstCountableTopology (sp6) :=
  propLogic76 _ _ _ Shared03.fact802 fact529 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact531 : SecondCountableTopology (sp25) :=
  propLogic76 _ _ _ Shared03.fact275 Shared03.fact515 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact532 : SecondCountableTopology (sp6) :=
  propLogic76 _ _ _ Shared03.fact801 fact531 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact533 : ¬(BaireSpace (sp25)) :=
  propLogic75 _ _ _ Shared03.fact488 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact534 : ¬(BaireSpace (sp6)) :=
  propLogic75 _ _ _ fact533 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact535 : T0Space (sp25) :=
  propLogic76 _ _ _ Shared03.fact212 Shared03.fact521 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact536 : T0Space (sp6) :=
  propLogic76 _ _ _ Shared03.fact115 fact535 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp25)))
private theorem fact537 : TopologyByExample.TDSpace (sp25) :=
  propLogic76 _ _ _ Shared03.fact278 Shared03.fact520 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact538 : ¬(T1Space (sp25)) :=
  propLogic77 _ _ _ Shared03.fact280 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact539 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic77 _ _ _ Shared03.fact270 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact540 : ¬(T2Space (sp25)) :=
  propLogic77 _ _ _ Shared03.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact541 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic75 _ _ _ Shared03.fact483 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact542 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic77 _ _ _ Shared03.fact269 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact543 : ¬(Finite (sp25)) :=
  propLogic77 _ _ _ Shared03.fact265 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact544 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic55 _ _ _ Shared02.fact694 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact545 : ¬(T1Space (sp10)) :=
  propLogic55 _ _ _ Shared02.fact698 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact546 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic55 _ _ _ Shared02.fact687 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact547 : ¬(T2Space (sp10)) :=
  propLogic55 _ _ _ Shared02.fact700 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact548 : TopologyByExample.DSpace (sp51) :=
  propLogic10 _ _ _ Shared03.fact264 Shared03.fact466 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact549 : TopologyByExample.DSpace (sp10) :=
  propLogic57 _ _ _ Shared02.fact676 fact548 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact550 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic55 _ _ _ Shared02.fact701 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact551 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic55 _ _ _ Shared02.fact693 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact552 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic55 _ _ _ Shared02.fact650 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact553 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic55 _ _ _ Shared02.fact691 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact554 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic55 _ _ _ Shared02.fact657 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact555 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic55 _ _ _ Shared02.fact663 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact556 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic10 _ _ _ Shared03.fact151 Shared03.fact463 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact557 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic57 _ _ _ Shared02.fact673 fact556 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition558 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1171 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1171
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition559 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1173 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1173
private theorem fact560 : ¬(CompactSpace (sp51)) :=
  have _h1172 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h1174 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic65 _ _ _ Shared03.fact140 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact561 : ¬(CompactSpace (sp10)) :=
  propLogic51 _ _ _ fact560 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact562 : LocallyCompactSpace (sp51) :=
  propLogic10 _ _ _ Shared03.fact150 Shared03.fact462 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact563 : LocallyCompactSpace (sp10) :=
  propLogic57 _ _ _ Shared02.fact688 fact562 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact564 : PrespectralSpace (sp51) :=
  propLogic10 _ _ _ Shared03.fact262 Shared03.fact460 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact565 : PrespectralSpace (sp10) :=
  propLogic57 _ _ _ Shared02.fact670 fact564 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact566 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h1187 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h1188 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic64 _ _ _ _ _ Shared03.fact458 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact567 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic51 _ _ _ fact566 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact568 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h1193 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h1194 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic67 _ _ _ Shared03.fact510 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact569 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic51 _ _ _ fact568 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact570 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic55 _ _ _ Shared02.fact704 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact571 : ¬(Finite (sp10)) :=
  propLogic55 _ _ _ Shared02.fact680 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact572 : ¬(Countable (sp51)) :=
  have _h1203 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h1204 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic67 _ _ _ Shared03.fact498 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact573 : ¬(Countable (sp10)) :=
  propLogic51 _ _ _ fact572 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact574 : FirstCountableTopology (sp51) :=
  propLogic10 _ _ _ Shared03.fact266 Shared03.fact504 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact575 : FirstCountableTopology (sp10) :=
  propLogic57 _ _ _ Shared02.fact685 fact574 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact576 : SecondCountableTopology (sp51) :=
  propLogic10 _ _ _ Shared03.fact275 Shared03.fact503 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact577 : SecondCountableTopology (sp10) :=
  propLogic57 _ _ _ Shared02.fact692 fact576 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact578 : ¬(BaireSpace (sp10)) :=
  propLogic55 _ _ _ Shared02.fact662 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact579 : T0Space (sp51) :=
  propLogic10 _ _ _ Shared03.fact212 Shared03.fact474 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact580 : T0Space (sp10) :=
  propLogic57 _ _ _ Shared02.fact696 fact579 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp51)))
private theorem fact581 : TopologyByExample.TDSpace (sp33) :=
  propLogic76 _ _ _ Shared03.fact278 Shared01.fact710 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact582 : ¬(T1Space (sp33)) :=
  propLogic77 _ _ _ Shared03.fact280 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact583 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic77 _ _ _ Shared03.fact270 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact584 : ¬(T2Space (sp33)) :=
  propLogic77 _ _ _ Shared03.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact585 : TopologyByExample.DSpace (sp33) :=
  propLogic76 _ _ _ Shared03.fact264 Shared01.fact694 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact586 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic75 _ _ _ Shared01.fact716 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact587 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic75 _ _ _ Shared01.fact708 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact588 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic75 _ _ _ Shared01.fact676 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact589 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic75 _ _ _ Shared01.fact706 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact590 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic75 _ _ _ Shared01.fact679 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact591 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic75 _ _ _ Shared01.fact681 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact592 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic76 _ _ _ Shared03.fact151 Shared01.fact690 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact593 : ¬(CompactSpace (sp33)) :=
  propLogic77 _ _ _ Shared03.fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact594 : LocallyCompactSpace (sp33) :=
  propLogic76 _ _ _ Shared03.fact150 Shared01.fact702 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact595 : PrespectralSpace (sp33) :=
  propLogic76 _ _ _ Shared03.fact262 Shared01.fact687 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact596 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic75 _ _ _ Shared01.fact683 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact597 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic77 _ _ _ Shared03.fact192 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact598 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic77 _ _ _ Shared03.fact269 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact599 : ¬(Finite (sp33)) :=
  propLogic77 _ _ _ Shared03.fact265 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact600 : ¬(Countable (sp33)) :=
  propLogic75 _ _ _ Shared01.fact692 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact601 : FirstCountableTopology (sp33) :=
  propLogic76 _ _ _ Shared03.fact266 Shared01.fact699 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact602 : SecondCountableTopology (sp33) :=
  propLogic76 _ _ _ Shared03.fact275 Shared01.fact707 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact603 : ¬(BaireSpace (sp33)) :=
  propLogic75 _ _ _ Shared01.fact680 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact604 : T0Space (sp33) :=
  propLogic76 _ _ _ Shared03.fact212 Shared01.fact712 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact605 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact606 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1272 : Nonempty TopologyByExample.KirchSpace := condition185
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact607 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic72 _ _ _ fact605 fact606 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact608 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic12 _ _ _ fact149 fact607 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact609 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact150 fact608 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact610 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic42 _ _ _ fact148 fact174 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact611 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact610 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact612 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact611 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact613 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact612 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact614 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic34 _ _ _ fact160 fact611 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact615 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact616 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic120 _ _ _ _ fact615 fact148 fact174 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact617 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact616 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact618 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact611 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact619 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact617 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact620 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic121 _ _ _ fact183 fact606 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact621 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic12 _ _ _ fact188 fact620 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact622 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic23 _ _ _ fact179 fact615 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact623 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic77 _ _ _ Shared03.fact116 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact624 : ¬(T1Space (sp15)) :=
  propLogic77 _ _ _ Shared02.fact697 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact625 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic77 _ _ _ Shared02.fact917 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact626 : ¬(T2Space (sp15)) :=
  propLogic77 _ _ _ Shared02.fact931 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact627 : ¬(TopologyByExample.DSpace (sp41)) :=
  propLogic75 _ _ _ Shared00.fact738 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact628 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic75 _ _ _ fact627 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact629 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic75 _ _ _ Shared00.fact746 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact630 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic75 _ _ _ fact629 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact631 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic75 _ _ _ Shared00.fact743 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact632 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic75 _ _ _ fact631 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact633 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic77 _ _ _ Shared03.fact117 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact634 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic75 _ _ _ Shared00.fact741 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact635 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic75 _ _ _ fact634 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact636 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic75 _ _ _ Shared00.fact728 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact637 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic75 _ _ _ fact636 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact638 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic75 _ _ _ Shared00.fact730 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact639 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic75 _ _ _ fact638 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact640 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic76 _ _ _ Shared03.fact151 Shared00.fact736 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact641 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact148 fact640 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact642 : ¬(CompactSpace (sp41)) :=
  propLogic77 _ _ _ Shared03.fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact643 : ¬(CompactSpace (sp15)) :=
  propLogic75 _ _ _ fact642 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact644 : LocallyCompactSpace (sp41) :=
  propLogic76 _ _ _ Shared03.fact150 Shared00.fact740 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact645 : LocallyCompactSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact147 fact644 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact646 : PrespectralSpace (sp41) :=
  propLogic76 _ _ _ Shared03.fact262 Shared00.fact735 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact647 : PrespectralSpace (sp15) :=
  propLogic76 _ _ _ Shared03.fact790 fact646 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact648 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic76 _ _ _ Shared03.fact261 Shared00.fact732 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact649 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic76 _ _ _ Shared02.fact19 fact648 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact650 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic77 _ _ _ Shared03.fact192 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact651 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic75 _ _ _ fact650 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact652 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic77 _ _ _ Shared02.fact935 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact653 : ¬(Finite (sp15)) :=
  propLogic77 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact654 : Countable (sp41) :=
  propLogic76 _ _ _ Shared03.fact164 Shared00.fact737 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact655 : Countable (sp15) :=
  propLogic76 _ _ _ Shared03.fact163 fact654 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact656 : FirstCountableTopology (sp41) :=
  propLogic76 _ _ _ Shared03.fact266 Shared00.fact739 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact657 : FirstCountableTopology (sp15) :=
  propLogic76 _ _ _ Shared03.fact802 fact656 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact658 : SecondCountableTopology (sp41) :=
  propLogic76 _ _ _ Shared03.fact275 Shared00.fact742 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact659 : SecondCountableTopology (sp15) :=
  propLogic76 _ _ _ Shared03.fact801 fact658 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact660 : ¬(BaireSpace (sp41)) :=
  propLogic75 _ _ _ Shared00.fact729 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact661 : ¬(BaireSpace (sp15)) :=
  propLogic75 _ _ _ fact660 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact662 : T0Space (sp41) :=
  propLogic76 _ _ _ Shared03.fact212 Shared00.fact745 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact663 : T0Space (sp15) :=
  propLogic76 _ _ _ Shared03.fact115 fact662 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp41)))
private theorem fact664 : TopologyByExample.TDSpace (sp41) :=
  propLogic76 _ _ _ Shared03.fact278 Shared00.fact744 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact665 : ¬(T1Space (sp41)) :=
  propLogic77 _ _ _ Shared03.fact280 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact666 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic77 _ _ _ Shared03.fact270 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact667 : ¬(T2Space (sp41)) :=
  propLogic77 _ _ _ Shared03.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact668 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic75 _ _ _ Shared00.fact727 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact669 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic77 _ _ _ Shared03.fact269 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact670 : ¬(Finite (sp41)) :=
  propLogic77 _ _ _ Shared03.fact265 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact671 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact694 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact672 : ¬(T1Space (sp38)) :=
  propLogic77 _ _ _ Shared03.fact280 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact673 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic77 _ _ _ Shared03.fact270 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact674 : ¬(T2Space (sp38)) :=
  propLogic77 _ _ _ Shared03.fact281 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact675 : TopologyByExample.DSpace (sp38) :=
  propLogic76 _ _ _ Shared03.fact264 Shared02.fact676 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact676 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact701 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact677 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact693 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact678 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic75 _ _ _ Shared02.fact650 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact679 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact691 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact680 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact657 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact681 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact663 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact682 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic76 _ _ _ Shared03.fact151 Shared02.fact673 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact683 : ¬(CompactSpace (sp38)) :=
  propLogic77 _ _ _ Shared03.fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact684 : LocallyCompactSpace (sp38) :=
  propLogic76 _ _ _ Shared03.fact150 Shared02.fact688 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact685 : PrespectralSpace (sp38) :=
  propLogic76 _ _ _ Shared03.fact262 Shared02.fact670 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact686 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic76 _ _ _ Shared03.fact261 Shared02.fact666 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic77 _ _ _ Shared03.fact192 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact688 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic77 _ _ _ Shared03.fact269 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact689 : ¬(Finite (sp38)) :=
  propLogic77 _ _ _ Shared03.fact265 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact690 : Countable (sp38) :=
  propLogic76 _ _ _ Shared03.fact164 Shared02.fact674 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact691 : FirstCountableTopology (sp38) :=
  propLogic76 _ _ _ Shared03.fact266 Shared02.fact685 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact692 : SecondCountableTopology (sp38) :=
  propLogic76 _ _ _ Shared03.fact275 Shared02.fact692 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact693 : ¬(BaireSpace (sp38)) :=
  propLogic75 _ _ _ Shared02.fact662 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact694 : T0Space (sp38) :=
  propLogic76 _ _ _ Shared03.fact212 Shared02.fact696 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact695 : TopologyByExample.TDSpace (sp66) :=
  propLogic73 _ _ _ Shared03.fact278 Shared03.fact653 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact696 : ¬(T1Space (sp66)) :=
  propLogic65 _ _ _ Shared03.fact280 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact697 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact650 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact698 : ¬(T2Space (sp66)) :=
  propLogic67 _ _ _ Shared03.fact665 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact699 : TopologyByExample.DSpace (sp66) :=
  propLogic73 _ _ _ Shared03.fact264 Shared03.fact610 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact700 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact611 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact701 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact612 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact702 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic67 _ _ _ Shared03.fact605 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact703 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact654 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact704 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact614 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact705 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact613 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact706 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic73 _ _ _ Shared03.fact151 Shared03.fact633 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact707 : ¬(CompactSpace (sp66)) :=
  propLogic65 _ _ _ Shared03.fact140 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact708 : LocallyCompactSpace (sp66) :=
  propLogic73 _ _ _ Shared03.fact150 Shared03.fact632 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact709 : PrespectralSpace (sp66) :=
  propLogic73 _ _ _ Shared03.fact262 Shared03.fact629 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact710 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic73 _ _ _ Shared03.fact261 Shared01.fact200 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact711 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic65 _ _ _ Shared03.fact192 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact712 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact670 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact713 : ¬(Finite (sp66)) :=
  propLogic67 _ _ _ Shared03.fact646 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact714 : Countable (sp66) :=
  propLogic73 _ _ _ Shared03.fact164 Shared03.fact616 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact715 : FirstCountableTopology (sp66) :=
  propLogic73 _ _ _ Shared03.fact266 Shared02.fact682 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact716 : SecondCountableTopology (sp66) :=
  propLogic73 _ _ _ Shared03.fact275 Shared03.fact668 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact717 : ¬(BaireSpace (sp66)) :=
  propLogic67 _ _ _ Shared03.fact619 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact718 : T0Space (sp66) :=
  propLogic73 _ _ _ Shared03.fact212 Shared03.fact661 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact719 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic77 _ _ _ Shared03.fact116 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact720 : ¬(T1Space (sp28)) :=
  propLogic77 _ _ _ Shared02.fact697 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact721 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic77 _ _ _ Shared02.fact917 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact722 : ¬(T2Space (sp28)) :=
  propLogic77 _ _ _ Shared02.fact931 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact723 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic75 _ _ _ Shared01.fact1108 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact724 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic75 _ _ _ Shared01.fact1148 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact725 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic75 _ _ _ Shared01.fact1134 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact726 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic77 _ _ _ Shared03.fact117 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact727 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic76 _ _ _ Shared00.fact348 Shared01.fact1127 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact728 : TopologyByExample.BSpace (sp58) :=
  propLogic57 _ _ _ Shared03.fact257 Shared02.fact351 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact729 : TopologyByExample.BSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact145 fact728 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact730 : TopologyByExample.CSpace (sp58) :=
  propLogic57 _ _ _ Shared03.fact260 Shared02.fact353 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact731 : TopologyByExample.CSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact146 fact730 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact732 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact148 Shared01.fact1107 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact733 : ¬(CompactSpace (sp28)) :=
  propLogic75 _ _ _ Shared01.fact1100 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact734 : LocallyCompactSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact147 Shared01.fact1120 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact735 : PrespectralSpace (sp28) :=
  propLogic76 _ _ _ Shared03.fact790 Shared01.fact1104 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact736 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic57 _ _ _ Shared03.fact261 Shared02.fact354 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact737 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic76 _ _ _ Shared02.fact19 fact736 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact738 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic75 _ _ _ Shared01.fact1122 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact739 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic77 _ _ _ Shared02.fact935 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact740 : ¬(Finite (sp28)) :=
  propLogic77 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact741 : Countable (sp58) :=
  propLogic57 _ _ _ Shared03.fact164 Shared03.fact167 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact742 : Countable (sp28) :=
  propLogic76 _ _ _ Shared03.fact163 fact741 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact743 : FirstCountableTopology (sp28) :=
  propLogic76 _ _ _ Shared03.fact802 Shared01.fact1113 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact744 : SecondCountableTopology (sp28) :=
  propLogic76 _ _ _ Shared03.fact801 Shared01.fact1131 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact745 : ¬(BaireSpace (sp28)) :=
  propLogic75 _ _ _ Shared01.fact1096 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact746 : T0Space (sp28) :=
  propLogic76 _ _ _ Shared03.fact115 Shared01.fact1137 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact747 : TopologyByExample.TDSpace (sp58) :=
  propLogic57 _ _ _ Shared03.fact278 Shared03.fact519 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact748 : AlexandrovDiscrete (sp58) :=
  propLogic57 _ _ _ Shared03.fact149 Shared03.fact156 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact749 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic31 _ _ fact671 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition750 : Nonempty (sp38) := by
  have h1558 : Nonempty TopologyByExample.KhalimskyLine := condition558
  let : Nonempty TopologyByExample.KhalimskyLine := h1558
  have h1557 : Nonempty (sp38) := inferInstance
  exact h1557
private theorem fact751 : ¬(T1Space (sp18)) :=
  have _h1559 : Nonempty (sp38) := condition750
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1562 : Nonempty (sp38) := condition750
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact753 : ¬(T2Space (sp18)) :=
  have _h1565 : Nonempty (sp38) := condition750
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact754 : TopologyByExample.DSpace (sp18) :=
  propLogic6 _ _ fact675 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact755 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic31 _ _ fact676 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact756 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic31 _ _ fact677 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact757 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic31 _ _ fact678 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic31 _ _ fact679 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic31 _ _ fact680 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic31 _ _ fact681 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic6 _ _ fact682 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact762 : CompactSpace (sp18) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact763 : LocallyCompactSpace (sp18) :=
  propLogic6 _ _ fact684 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact764 : PrespectralSpace (sp18) :=
  propLogic6 _ _ fact685 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact765 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic6 _ _ fact686 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact766 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic31 _ _ fact687 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact767 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1594 : Nonempty (sp38) := condition750
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact768 : ¬(Finite (sp18)) :=
  propLogic31 _ _ fact689 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact769 : Countable (sp18) :=
  propLogic6 _ _ fact690 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact770 : FirstCountableTopology (sp18) :=
  propLogic6 _ _ fact691 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact771 : SecondCountableTopology (sp18) :=
  propLogic6 _ _ fact692 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact772 : ¬(BaireSpace (sp18)) :=
  propLogic31 _ _ fact693 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact773 : T0Space (sp18) :=
  propLogic6 _ _ fact694 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact774 : TopologyByExample.TDSpace (sp45) :=
  propLogic6 _ _ fact695 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition775 : Nonempty (sp66) := by
  have h1612 : Nonempty TopologyByExample.KhalimskyLine := condition558
  let : Nonempty TopologyByExample.KhalimskyLine := h1612
  have h1611 : Nonempty (sp66) := inferInstance
  exact h1611
private theorem fact776 : ¬(T1Space (sp45)) :=
  have _h1613 : Nonempty (sp66) := condition775
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact777 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1616 : Nonempty (sp66) := condition775
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact778 : ¬(T2Space (sp45)) :=
  have _h1619 : Nonempty (sp66) := condition775
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact779 : TopologyByExample.DSpace (sp45) :=
  propLogic6 _ _ fact699 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact780 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic31 _ _ fact700 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact781 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic31 _ _ fact701 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact782 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic31 _ _ fact702 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact783 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic31 _ _ fact703 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact784 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic31 _ _ fact704 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact785 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic31 _ _ fact705 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact786 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic6 _ _ fact706 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact787 : CompactSpace (sp45) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact788 : LocallyCompactSpace (sp45) :=
  propLogic6 _ _ fact708 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact789 : PrespectralSpace (sp45) :=
  propLogic6 _ _ fact709 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact790 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic6 _ _ fact710 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact791 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic31 _ _ fact711 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact792 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1648 : Nonempty (sp66) := condition775
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact793 : ¬(Finite (sp45)) :=
  propLogic31 _ _ fact713 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact794 : Countable (sp45) :=
  propLogic6 _ _ fact714 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact795 : FirstCountableTopology (sp45) :=
  propLogic6 _ _ fact715 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact796 : SecondCountableTopology (sp45) :=
  propLogic6 _ _ fact716 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact797 : ¬(BaireSpace (sp45)) :=
  propLogic31 _ _ fact717 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact798 : T0Space (sp45) :=
  propLogic6 _ _ fact718 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact799 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic31 _ _ fact719 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition800 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1666 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1666
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition801 : Nonempty (sp28) := by
  have h1667 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  let : Nonempty TopologyByExample.NatTopScottSpace := h1667
  have h1665 : Nonempty (sp28) := inferInstance
  exact h1665
private theorem fact802 : ¬(T1Space (sp9)) :=
  have _h1668 : Nonempty (sp28) := condition801
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact803 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1671 : Nonempty (sp28) := condition801
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact804 : ¬(T2Space (sp9)) :=
  have _h1674 : Nonempty (sp28) := condition801
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact805 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic31 _ _ fact723 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact806 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic31 _ _ fact724 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact807 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic31 _ _ fact725 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact808 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic31 _ _ fact726 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact809 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic6 _ _ fact727 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact810 : TopologyByExample.BSpace (sp9) :=
  propLogic6 _ _ fact729 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact811 : TopologyByExample.CSpace (sp9) :=
  propLogic6 _ _ fact731 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact812 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic6 _ _ fact732 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact813 : CompactSpace (sp9) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact814 : LocallyCompactSpace (sp9) :=
  propLogic6 _ _ fact734 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact815 : PrespectralSpace (sp9) :=
  propLogic6 _ _ fact735 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact816 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic6 _ _ fact737 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact817 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic31 _ _ fact738 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact818 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1703 : Nonempty (sp28) := condition801
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact819 : ¬(Finite (sp9)) :=
  propLogic31 _ _ fact740 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact820 : Countable (sp9) :=
  propLogic6 _ _ fact742 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact821 : FirstCountableTopology (sp9) :=
  propLogic6 _ _ fact743 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact822 : SecondCountableTopology (sp9) :=
  propLogic6 _ _ fact744 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact823 : ¬(BaireSpace (sp9)) :=
  propLogic31 _ _ fact745 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact824 : T0Space (sp9) :=
  propLogic6 _ _ fact746 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact825 : TopologyByExample.TDSpace (sp31) :=
  propLogic6 _ _ fact747 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition826 : Nonempty (sp58) := by
  have h1721 : Nonempty TopologyByExample.KhalimskyLine := condition558
  let : Nonempty TopologyByExample.KhalimskyLine := h1721
  have h1720 : Nonempty (sp58) := inferInstance
  exact h1720
private theorem fact827 : ¬(T1Space (sp31)) :=
  have _h1722 : Nonempty (sp58) := condition826
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact828 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1725 : Nonempty (sp58) := condition826
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact829 : ¬(T2Space (sp31)) :=
  have _h1728 : Nonempty (sp58) := condition826
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact830 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact1108 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact831 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact1148 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact832 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact1134 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact833 : AlexandrovDiscrete (sp31) :=
  propLogic6 _ _ fact748 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact834 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic6 _ _ Shared01.fact1127 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact835 : TopologyByExample.BSpace (sp31) :=
  propLogic6 _ _ fact728 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact836 : TopologyByExample.CSpace (sp31) :=
  propLogic6 _ _ fact730 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact837 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic6 _ _ Shared01.fact1107 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact838 : CompactSpace (sp31) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact839 : LocallyCompactSpace (sp31) :=
  propLogic6 _ _ Shared01.fact1120 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact840 : PrespectralSpace (sp31) :=
  propLogic6 _ _ Shared01.fact1104 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact841 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic6 _ _ fact736 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact842 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact1122 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact843 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1757 : Nonempty (sp58) := condition826
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact844 : ¬(Finite (sp31)) :=
  propLogic31 _ _ Shared01.fact1110 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact845 : Countable (sp31) :=
  propLogic6 _ _ fact741 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact846 : FirstCountableTopology (sp31) :=
  propLogic6 _ _ Shared01.fact1113 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact847 : SecondCountableTopology (sp31) :=
  propLogic6 _ _ Shared01.fact1131 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact848 : ¬(BaireSpace (sp31)) :=
  propLogic31 _ _ Shared01.fact1096 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact849 : T0Space (sp31) :=
  propLogic6 _ _ Shared01.fact1137 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact850 : TopologyByExample.TDSpace (sp5) :=
  propLogic6 _ _ fact31 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition851 : Nonempty (sp68) := by
  have h1775 : Nonempty (sp68) := inferInstance
  exact h1775
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition852 : Nonempty (sp23) := by
  have h1776 : Nonempty (sp68) := condition851
  let : Nonempty (sp68) := h1776
  have h1774 : Nonempty (sp23) := inferInstance
  exact h1774
private theorem fact853 : ¬(T1Space (sp5)) :=
  have _h1777 : Nonempty (sp23) := condition852
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact854 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1780 : Nonempty (sp23) := condition852
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact855 : ¬(T2Space (sp5)) :=
  have _h1783 : Nonempty (sp23) := condition852
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact856 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic31 _ _ fact41 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact857 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic31 _ _ fact43 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact858 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic31 _ _ fact45 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact859 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic30 _ _ fact48 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact860 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic81 _ _ _ fact50 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact861 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic31 _ _ fact61 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact862 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic31 _ _ fact63 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact863 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic6 _ _ fact71 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact864 : ¬(CompactSpace (sp5)) :=
  propLogic31 _ _ fact73 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact865 : LocallyCompactSpace (sp5) :=
  propLogic6 _ _ fact75 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact866 : ¬(PrespectralSpace (sp5)) :=
  propLogic31 _ _ fact76 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact867 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic31 _ _ fact78 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact868 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic31 _ _ fact83 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact869 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1812 : Nonempty (sp23) := condition852
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact870 : ¬(Finite (sp5)) :=
  propLogic31 _ _ fact87 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact871 : ¬(Countable (sp5)) :=
  propLogic31 _ _ fact92 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact872 : ¬(FirstCountableTopology (sp5)) :=
  propLogic31 _ _ fact97 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact873 : ¬(SecondCountableTopology (sp5)) :=
  propLogic31 _ _ fact100 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact874 : BaireSpace (sp5) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact875 : T0Space (sp5) :=
  propLogic6 _ _ fact106 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact876 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic31 _ _ Shared02.fact1193 («conditional_rule.closed-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition877 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1830 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1830
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition878 : Nonempty (sp20) := by
  have h1831 : Nonempty TopologyByExample.SpecRealSpace := condition877
  let : Nonempty TopologyByExample.SpecRealSpace := h1831
  have h1829 : Nonempty (sp20) := inferInstance
  exact h1829
private theorem fact879 : ¬(T1Space (sp4)) :=
  have _h1832 : Nonempty (sp20) := condition878
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact880 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1835 : Nonempty (sp20) := condition878
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact881 : ¬(T2Space (sp4)) :=
  have _h1838 : Nonempty (sp20) := condition878
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact882 : TopologyByExample.DSpace (sp4) :=
  propLogic6 _ _ Shared02.fact1192 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact883 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic31 _ _ fact113 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact884 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic31 _ _ fact115 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact885 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic30 _ _ fact117 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact886 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic81 _ _ _ fact119 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact887 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic31 _ _ fact121 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact888 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic31 _ _ fact123 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact889 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic6 _ _ Shared02.fact1190 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact890 : ¬(CompactSpace (sp4)) :=
  propLogic31 _ _ fact125 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact891 : LocallyCompactSpace (sp4) :=
  propLogic6 _ _ fact127 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact892 : ¬(PrespectralSpace (sp4)) :=
  propLogic31 _ _ fact129 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact893 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic31 _ _ fact131 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact894 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic31 _ _ fact133 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact895 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1867 : Nonempty (sp20) := condition878
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact896 : ¬(Finite (sp4)) :=
  propLogic31 _ _ fact137 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact897 : ¬(Countable (sp4)) :=
  propLogic31 _ _ fact139 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact898 : ¬(FirstCountableTopology (sp4)) :=
  propLogic31 _ _ fact141 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact899 : ¬(SecondCountableTopology (sp4)) :=
  propLogic31 _ _ fact143 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact900 : BaireSpace (sp4) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact901 : T0Space (sp4) :=
  propLogic6 _ _ Shared02.fact1195 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact902 : ¬(TopologyByExample.TDSpace (sp53)) :=
  have _h1882 : Nonempty (sp69) := condition32
  have _h1883 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic51 _ _ _ Shared03.fact659 («conditional_rule.product-t-d» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact903 : ¬(T1Space (sp53)) :=
  have _h1886 : Nonempty (sp69) := condition32
  have _h1887 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic51 _ _ _ Shared03.fact663 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact904 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1890 : Nonempty (sp69) := condition32
  have _h1891 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic58 _ _ _ Shared02.fact307 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact905 : ¬(T2Space (sp53)) :=
  have _h1894 : Nonempty (sp69) := condition32
  have _h1895 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic55 _ _ _ Shared02.fact311 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact906 : TopologyByExample.DSpace (sp53) :=
  propLogic9 _ _ _ Shared02.fact304 Shared03.fact642 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact907 : TopologyByExample.SoberSpace (sp53) :=
  propLogic9 _ _ _ Shared02.fact309 Shared03.fact640 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact908 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic4 _ _ fact907 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact909 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h1904 : Nonempty (sp69) := condition32
  have _h1905 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic55 _ _ _ Shared02.fact288 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact910 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h1908 : Nonempty (sp69) := condition32
  have _h1909 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic56 _ _ _ _ _ Shared02.fact308 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact911 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h1912 : Nonempty (sp69) := condition32
  have _h1913 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic55 _ _ _ Shared02.fact287 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact912 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h1916 : Nonempty (sp69) := condition32
  have _h1917 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic55 _ _ _ Shared02.fact293 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact913 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic9 _ _ _ Shared02.fact301 Shared03.fact635 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact914 : ¬(CompactSpace (sp53)) :=
  have _h1922 : Nonempty (sp69) := condition32
  have _h1923 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic55 _ _ _ Shared02.fact297 («conditional_rule.product-compact» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact915 : LocallyCompactSpace (sp53) :=
  propLogic9 _ _ _ Shared02.fact300 Shared03.fact634 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact916 : ¬(PrespectralSpace (sp53)) :=
  have _h1928 : Nonempty (sp69) := condition32
  have _h1929 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic55 _ _ _ Shared02.fact286 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact917 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h1932 : Nonempty (sp69) := condition32
  have _h1933 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic61 _ _ _ _ _ Shared02.fact294 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact918 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h1936 : Nonempty (sp69) := condition32
  have _h1937 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic55 _ _ _ Shared02.fact305 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact919 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1940 : Nonempty (sp69) := condition32
  have _h1941 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic55 _ _ _ Shared02.fact312 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact920 : ¬(Finite (sp53)) :=
  have _h1944 : Nonempty (sp69) := condition32
  have _h1945 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic55 _ _ _ Shared02.fact306 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact921 : ¬(Countable (sp53)) :=
  have _h1948 : Nonempty (sp69) := condition32
  have _h1949 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic55 _ _ _ Shared02.fact303 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact922 : ¬(FirstCountableTopology (sp53)) :=
  have _h1952 : Nonempty (sp69) := condition32
  propLogic17 _ _ Shared03.fact648 («conditional_rule.product-first-countable-second-factor» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact923 : ¬(SecondCountableTopology (sp53)) :=
  have _h1955 : Nonempty (sp69) := condition32
  propLogic17 _ _ Shared03.fact656 («conditional_rule.product-second-countable-second-factor» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact924 : BaireSpace (sp53) :=
  have _h1958 : Nonempty (sp69) := condition32
  have _h1959 : Nonempty TopologyByExample.SpecRealSpace := condition877
  propLogic60 _ _ _ _ _ _ _ Shared02.fact290 Shared03.fact634 Shared03.fact641 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact925 : T0Space (sp53) :=
  propLogic9 _ _ _ Shared02.fact310 Shared03.fact639 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact926 : TopologyByExample.TDSpace (sp46) :=
  propLogic9 _ _ _ fact29 Shared03.fact321 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition927 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1967 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1967
private theorem fact928 : ¬(T1Space (sp46)) :=
  have _h1966 : Nonempty (sp68) := condition851
  have _h1968 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic51 _ _ _ Shared03.fact322 («conditional_rule.product-t1» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1971 : Nonempty (sp68) := condition851
  have _h1972 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic62 _ _ _ Shared03.fact317 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : ¬(T2Space (sp46)) :=
  have _h1975 : Nonempty (sp68) := condition851
  have _h1976 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic51 _ _ _ Shared03.fact323 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : TopologyByExample.DSpace (sp68) :=
  propLogic5 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp68)))
private theorem fact932 : TopologyByExample.DSpace (sp46) :=
  propLogic9 _ _ _ fact931 Shared03.fact314 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : TopologyByExample.SoberSpace (sp68) :=
  propLogic46 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact934 : TopologyByExample.SoberSpace (sp46) :=
  propLogic9 _ _ _ fact933 Shared03.fact320 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact935 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic4 _ _ fact934 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp46)))
private theorem fact936 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h1989 : Nonempty (sp68) := condition851
  have _h1990 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ fact47 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact937 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h1993 : Nonempty (sp68) := condition851
  have _h1994 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic56 _ _ _ _ _ fact49 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h1997 : Nonempty (sp68) := condition851
  have _h1998 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ fact60 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact939 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h2001 : Nonempty (sp68) := condition851
  have _h2002 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ fact62 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact940 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic9 _ _ _ fact69 Shared03.fact154 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact941 : CompactSpace (sp46) :=
  propLogic9 _ _ _ fact66 Shared03.fact312 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact942 : LocallyCompactSpace (sp46) :=
  propLogic9 _ _ _ fact68 Shared03.fact153 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact943 : ¬(PrespectralSpace (sp46)) :=
  have _h2011 : Nonempty (sp68) := condition851
  have _h2012 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ fact59 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact944 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h2015 : Nonempty (sp68) := condition851
  have _h2016 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic53 _ _ _ _ _ Shared03.fact131 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact945 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h2019 : Nonempty (sp68) := condition851
  have _h2020 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ fact82 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact946 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2023 : Nonempty (sp68) := condition851
  have _h2024 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ fact58 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact947 : ¬(Finite (sp46)) :=
  have _h2027 : Nonempty (sp68) := condition851
  have _h2028 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ fact86 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact948 : ¬(Countable (sp46)) :=
  have _h2031 : Nonempty (sp68) := condition851
  have _h2032 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ fact91 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact949 : ¬(FirstCountableTopology (sp46)) :=
  have _h2035 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic17 _ _ fact96 («conditional_rule.product-first-countable-first-factor» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact950 : ¬(SecondCountableTopology (sp46)) :=
  have _h2038 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic17 _ _ fact99 («conditional_rule.product-second-countable-first-factor» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact951 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic9 _ _ _ fact26 fact64 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact952 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic9 _ _ _ fact951 fact64 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact953 : BaireSpace (sp68) :=
  propLogic25 _ _ fact952 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact954 : BaireSpace (sp46) :=
  have _h2047 : Nonempty (sp68) := condition851
  have _h2048 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic60 _ _ _ _ _ _ _ fact953 Shared03.fact153 Shared03.fact325 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact955 : T0Space (sp46) :=
  propLogic9 _ _ _ fact104 Shared03.fact213 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact956 : TopologyByExample.TDSpace (sp57) :=
  propLogic6 _ _ fact29 («conditional_rule.open-extension-t-d» (X := (sp68)))
private theorem fact957 : ¬(T1Space (sp57)) :=
  have _h2055 : Nonempty (sp68) := condition851
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact958 : ¬(TopologyByExample.KCSpace (sp57)) :=
  have _h2058 : Nonempty (sp68) := condition851
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact959 : ¬(T2Space (sp57)) :=
  have _h2061 : Nonempty (sp68) := condition851
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact960 : TopologyByExample.DSpace (sp57) :=
  propLogic6 _ _ fact931 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact961 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic48 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact962 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic6 _ _ fact961 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact963 : TopologyByExample.SoberSpace (sp57) :=
  propLogic6 _ _ fact933 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact964 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic31 _ _ fact47 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact965 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic31 _ _ fact49 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact966 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic31 _ _ fact60 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact967 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic31 _ _ fact62 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact968 : TopologyByExample.CoreCompactSpace (sp57) :=
  propLogic6 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact969 : CompactSpace (sp57) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact970 : LocallyCompactSpace (sp57) :=
  propLogic6 _ _ fact68 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact971 : ¬(PrespectralSpace (sp57)) :=
  propLogic31 _ _ fact59 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact972 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic43 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact973 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic6 _ _ fact972 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact974 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic31 _ _ fact82 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact975 : ¬(ZeroDimensionalSpace (sp57)) :=
  have _h2094 : Nonempty (sp68) := condition851
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact976 : ¬(Finite (sp57)) :=
  propLogic31 _ _ fact86 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact977 : ¬(Countable (sp57)) :=
  propLogic31 _ _ fact91 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact978 : ¬(FirstCountableTopology (sp57)) :=
  propLogic31 _ _ fact96 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact979 : ¬(SecondCountableTopology (sp57)) :=
  propLogic31 _ _ fact99 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact980 : BaireSpace (sp57) :=
  propLogic6 _ _ fact953 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact981 : T0Space (sp57) :=
  propLogic6 _ _ fact104 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact982 : T2Space (sp68) :=
  propLogic107 _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact983 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic31 _ _ fact190 («conditional_rule.closed-extension-t-d» (X := (sp27)))
private theorem fact984 : ¬(T1Space (sp7)) :=
  have _h2113 : Nonempty (sp27) := condition289
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp27)))
private theorem fact985 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2116 : Nonempty (sp27) := condition289
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp27)))
private theorem fact986 : ¬(T2Space (sp7)) :=
  have _h2119 : Nonempty (sp27) := condition289
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp27)))
private theorem fact987 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic31 _ _ fact194 («conditional_rule.closed-extension-d-space» (X := (sp27)))
private theorem fact988 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic31 _ _ fact195 («conditional_rule.closed-extension-well-filtered» (X := (sp27)))
private theorem fact989 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic31 _ _ fact196 («conditional_rule.closed-extension-sober» (X := (sp27)))
private theorem fact990 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic30 _ _ fact197 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp27)))
private theorem fact991 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic81 _ _ _ fact198 («conditional_rule.closed-extension-scott» (X := (sp27)))
private theorem fact992 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic31 _ _ fact199 («conditional_rule.closed-extension-b-space» (X := (sp27)))
private theorem fact993 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic31 _ _ fact200 («conditional_rule.closed-extension-c-space» (X := (sp27)))
private theorem fact994 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic6 _ _ fact201 («conditional_rule.closed-extension-core-compact» (X := (sp27)))
private theorem fact995 : ¬(CompactSpace (sp7)) :=
  propLogic31 _ _ fact202 («conditional_rule.closed-extension-compact» (X := (sp27)))
private theorem fact996 : LocallyCompactSpace (sp7) :=
  propLogic6 _ _ fact203 («conditional_rule.closed-extension-locally-compact» (X := (sp27)))
private theorem fact997 : ¬(PrespectralSpace (sp7)) :=
  propLogic31 _ _ fact204 («conditional_rule.closed-extension-compact-open-basis» (X := (sp27)))
private theorem fact998 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic31 _ _ fact205 («conditional_rule.closed-extension-coherent» (X := (sp27)))
private theorem fact999 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic31 _ _ fact206 («conditional_rule.closed-extension-noetherian» (X := (sp27)))
private theorem fact1000 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2148 : Nonempty (sp27) := condition289
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp27)))
private theorem fact1001 : ¬(Finite (sp7)) :=
  propLogic31 _ _ fact208 («conditional_rule.closed-extension-finite» (X := (sp27)))
private theorem fact1002 : ¬(Countable (sp7)) :=
  propLogic31 _ _ fact209 («conditional_rule.closed-extension-countable» (X := (sp27)))
private theorem fact1003 : FirstCountableTopology (sp7) :=
  propLogic6 _ _ fact210 («conditional_rule.closed-extension-first-countable» (X := (sp27)))
private theorem fact1004 : ¬(SecondCountableTopology (sp7)) :=
  propLogic31 _ _ fact211 («conditional_rule.closed-extension-second-countable» (X := (sp27)))
private theorem fact1005 : BaireSpace (sp7) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp27)))
private theorem fact1006 : T0Space (sp7) :=
  propLogic6 _ _ fact213 («conditional_rule.closed-extension-t0» (X := (sp27)))
private theorem fact1007 : TopologyByExample.TDSpace (sp17) :=
  propLogic6 _ _ fact263 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1008 : Nonempty (sp40) := by
  have h2166 : Nonempty TopologyByExample.LongRay := condition288
  let : Nonempty TopologyByExample.LongRay := h2166
  have h2165 : Nonempty (sp40) := inferInstance
  exact h2165
private theorem fact1009 : ¬(T1Space (sp17)) :=
  have _h2167 : Nonempty (sp40) := condition1008
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1010 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2170 : Nonempty (sp40) := condition1008
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1011 : ¬(T2Space (sp17)) :=
  have _h2173 : Nonempty (sp40) := condition1008
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1012 : TopologyByExample.DSpace (sp17) :=
  propLogic6 _ _ fact267 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1013 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic31 _ _ fact268 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1014 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic31 _ _ fact269 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1015 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic30 _ _ fact270 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1016 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic81 _ _ _ fact271 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1017 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic31 _ _ fact272 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1018 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic31 _ _ fact273 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1019 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic6 _ _ fact274 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1020 : ¬(CompactSpace (sp17)) :=
  propLogic31 _ _ fact275 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1021 : LocallyCompactSpace (sp17) :=
  propLogic6 _ _ fact276 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1022 : ¬(PrespectralSpace (sp17)) :=
  propLogic31 _ _ fact277 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1023 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic31 _ _ fact278 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1024 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic31 _ _ fact279 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1025 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2202 : Nonempty (sp40) := condition1008
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1026 : ¬(Finite (sp17)) :=
  propLogic31 _ _ fact281 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1027 : ¬(Countable (sp17)) :=
  propLogic31 _ _ fact282 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1028 : FirstCountableTopology (sp17) :=
  propLogic6 _ _ fact283 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1029 : ¬(SecondCountableTopology (sp17)) :=
  propLogic31 _ _ fact284 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1030 : BaireSpace (sp17) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1031 : T0Space (sp17) :=
  propLogic6 _ _ fact286 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1032 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic67 _ _ _ Shared02.fact927 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1033 : ¬(T1Space (sp35)) :=
  propLogic67 _ _ _ Shared02.fact930 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1034 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic67 _ _ _ Shared02.fact918 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1035 : ¬(T2Space (sp35)) :=
  propLogic67 _ _ _ Shared02.fact932 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1036 : TopologyByExample.DSpace (sp35) :=
  propLogic73 _ _ _ fact242 Shared02.fact912 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1037 : TopologyByExample.WellFilteredSpace TopologyByExample.LongRay :=
  propLogic4 _ _ Shared02.fact1058 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1038 : TopologyByExample.WellFilteredSpace (sp35) :=
  propLogic73 _ _ _ fact1037 Shared02.fact933 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1039 : TopologyByExample.SoberSpace TopologyByExample.LongRay :=
  propLogic5 _ _ Shared02.fact1057 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1040 : TopologyByExample.SoberSpace (sp35) :=
  propLogic73 _ _ _ fact1039 Shared02.fact926 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1041 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic65 _ _ _ Shared01.fact397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1042 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic65 _ _ _ Shared01.fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1043 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic65 _ _ _ Shared01.fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1044 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic65 _ _ _ Shared01.fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1045 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic73 _ _ _ Shared02.fact1069 Shared02.fact905 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1046 : ¬(CompactSpace (sp35)) :=
  propLogic65 _ _ _ Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1047 : LocallyCompactSpace (sp35) :=
  propLogic73 _ _ _ Shared02.fact1068 Shared02.fact919 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1048 : ¬(PrespectralSpace (sp35)) :=
  propLogic65 _ _ _ Shared01.fact403 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1049 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic67 _ _ _ Shared02.fact899 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1050 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic65 _ _ _ Shared01.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1051 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic65 _ _ _ Shared01.fact402 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1052 : ¬(Finite (sp35)) :=
  propLogic65 _ _ _ Shared01.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1053 : ¬(Countable (sp35)) :=
  propLogic65 _ _ _ Shared01.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1054 : FirstCountableTopology (sp35) :=
  propLogic73 _ _ _ Shared02.fact1077 Shared02.fact916 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1055 : ¬(SecondCountableTopology (sp35)) :=
  propLogic65 _ _ _ Shared02.fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1056 : SeqCompactSpace TopologyByExample.LongRay := TopologyByExample.LongRay.instSeqCompactSpace
private theorem fact1057 : CountablyCompactSpace TopologyByExample.LongRay :=
  propLogic5 _ _ fact1056 (fun _ ↦ «conditional_rule.sequentially-compact-implies-countably-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1058 : BaireSpace TopologyByExample.LongRay :=
  propLogic9 _ _ _ fact1057 Shared02.fact1067 (fun _ _ ↦ «conditional_rule.countably-compact-regular-implies-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1059 : BaireSpace (sp35) :=
  propLogic73 _ _ _ fact1058 Shared02.fact892 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1060 : T0Space (sp35) :=
  propLogic73 _ _ _ Shared02.fact1094 Shared02.fact929 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1061 : TopologyByExample.TDSpace (sp54) :=
  propLogic9 _ _ _ Shared01.fact405 Shared03.fact321 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1062 : ¬(T1Space (sp54)) :=
  have _h2275 : Nonempty TopologyByExample.LongRay := condition288
  have _h2276 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic51 _ _ _ Shared03.fact322 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1063 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2279 : Nonempty TopologyByExample.LongRay := condition288
  have _h2280 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic62 _ _ _ Shared03.fact317 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1064 : ¬(T2Space (sp54)) :=
  have _h2283 : Nonempty TopologyByExample.LongRay := condition288
  have _h2284 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic51 _ _ _ Shared03.fact323 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1065 : TopologyByExample.DSpace (sp54) :=
  propLogic9 _ _ _ fact242 Shared03.fact314 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1066 : TopologyByExample.SoberSpace (sp54) :=
  propLogic9 _ _ _ fact1039 Shared03.fact320 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1067 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic4 _ _ fact1066 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp54)))
private theorem fact1068 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h2293 : Nonempty TopologyByExample.LongRay := condition288
  have _h2294 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ Shared01.fact397 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1069 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h2297 : Nonempty TopologyByExample.LongRay := condition288
  have _h2298 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic56 _ _ _ _ _ Shared01.fact419 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1070 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h2301 : Nonempty TopologyByExample.LongRay := condition288
  have _h2302 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ Shared01.fact404 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1071 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h2305 : Nonempty TopologyByExample.LongRay := condition288
  have _h2306 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ Shared01.fact406 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1072 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic9 _ _ _ Shared02.fact1069 Shared03.fact154 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1073 : ¬(CompactSpace (sp54)) :=
  have _h2311 : Nonempty TopologyByExample.LongRay := condition288
  have _h2312 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ Shared01.fact408 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1074 : LocallyCompactSpace (sp54) :=
  propLogic9 _ _ _ Shared02.fact1068 Shared03.fact153 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1075 : ¬(PrespectralSpace (sp54)) :=
  have _h2317 : Nonempty TopologyByExample.LongRay := condition288
  have _h2318 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ Shared01.fact403 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1076 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h2321 : Nonempty TopologyByExample.LongRay := condition288
  have _h2322 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic53 _ _ _ _ _ Shared03.fact131 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1077 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h2325 : Nonempty TopologyByExample.LongRay := condition288
  have _h2326 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ Shared01.fact418 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1078 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2329 : Nonempty TopologyByExample.LongRay := condition288
  have _h2330 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ Shared01.fact402 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1079 : ¬(Finite (sp54)) :=
  have _h2333 : Nonempty TopologyByExample.LongRay := condition288
  have _h2334 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ Shared01.fact416 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1080 : ¬(Countable (sp54)) :=
  have _h2337 : Nonempty TopologyByExample.LongRay := condition288
  have _h2338 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic55 _ _ _ Shared01.fact415 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1081 : FirstCountableTopology (sp54) :=
  propLogic9 _ _ _ Shared02.fact1077 Shared03.fact316 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1082 : ¬(SecondCountableTopology (sp54)) :=
  have _h2343 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic17 _ _ Shared02.fact1087 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1083 : BaireSpace (sp54) :=
  have _h2346 : Nonempty TopologyByExample.LongRay := condition288
  have _h2347 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition927
  propLogic60 _ _ _ _ _ _ _ fact1058 Shared03.fact153 Shared03.fact325 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1084 : T0Space (sp54) :=
  propLogic9 _ _ _ Shared02.fact1094 Shared03.fact213 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1085 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic18 _ _ fact287 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact1086 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic18 _ _ fact293 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1087 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact1086 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact1088 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic18 _ _ fact304 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1089 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact1088 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1090 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp8)))
private theorem fact1091 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h2366 : Nonempty (sp27) := condition289
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp27)))
private theorem fact1092 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic17 _ _ fact1091 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp8)))
private theorem fact1093 : ¬(T2Space (sp0)) :=
  propLogic28 _ _ _ fact1090 fact1092 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1094 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic18 _ _ fact294 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1095 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic18 _ _ fact295 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1096 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic17 _ _ fact296 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1097 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact297 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1098 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic18 _ _ fact298 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1099 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic18 _ _ fact299 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1100 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic20 _ _ fact300 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1101 : CompactSpace (sp0) :=
  propLogic20 _ _ fact301 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1102 : LocallyCompactSpace (sp0) :=
  propLogic20 _ _ fact302 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1103 : ¬(PrespectralSpace (sp0)) :=
  propLogic18 _ _ fact303 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1104 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic18 _ _ fact305 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1105 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic28 _ _ _ fact1102 fact1103 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp0)))
private theorem fact1106 : ¬(Finite (sp0)) :=
  propLogic18 _ _ fact307 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1107 : ¬(Countable (sp0)) :=
  propLogic18 _ _ fact308 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1108 : FirstCountableTopology (sp0) :=
  propLogic20 _ _ fact309 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1109 : ¬(SecondCountableTopology (sp0)) :=
  propLogic18 _ _ fact310 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1110 : BaireSpace (sp0) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1111 : T0Space (sp0) :=
  propLogic20 _ _ fact312 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1112 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic31 _ _ fact313 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1113 : ¬(T1Space (sp36)) :=
  have _h2409 : Nonempty (sp61) := condition410
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1114 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h2412 : Nonempty (sp61) := condition410
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1115 : ¬(T2Space (sp36)) :=
  have _h2415 : Nonempty (sp61) := condition410
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1116 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic31 _ _ fact317 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1117 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic31 _ _ fact318 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1118 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic31 _ _ fact319 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1119 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic30 _ _ fact320 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1120 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic81 _ _ _ fact321 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1121 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic31 _ _ fact322 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1122 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic31 _ _ fact323 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1123 : TopologyByExample.CoreCompactSpace (sp36) :=
  propLogic6 _ _ fact324 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1124 : ¬(CompactSpace (sp36)) :=
  propLogic31 _ _ fact325 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1125 : LocallyCompactSpace (sp36) :=
  propLogic6 _ _ fact326 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1126 : ¬(PrespectralSpace (sp36)) :=
  propLogic31 _ _ fact327 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1127 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic6 _ _ fact328 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1128 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic31 _ _ fact329 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1129 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h2444 : Nonempty (sp61) := condition410
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1130 : ¬(Finite (sp36)) :=
  propLogic31 _ _ fact331 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1131 : ¬(Countable (sp36)) :=
  propLogic31 _ _ fact332 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1132 : FirstCountableTopology (sp36) :=
  propLogic6 _ _ fact333 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1133 : ¬(SecondCountableTopology (sp36)) :=
  propLogic31 _ _ fact334 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1134 : BaireSpace (sp36) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1135 : T0Space (sp36) :=
  propLogic6 _ _ fact336 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1136 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic31 _ _ fact337 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1137 : Nonempty (sp43) := by
  have h2462 : Nonempty TopologyByExample.LongRay := condition288
  let : Nonempty TopologyByExample.LongRay := h2462
  have h2461 : Nonempty (sp43) := inferInstance
  exact h2461
private theorem fact1138 : ¬(T1Space (sp21)) :=
  have _h2463 : Nonempty (sp43) := condition1137
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact1139 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2466 : Nonempty (sp43) := condition1137
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact1140 : ¬(T2Space (sp21)) :=
  have _h2469 : Nonempty (sp43) := condition1137
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact1141 : TopologyByExample.DSpace (sp21) :=
  propLogic6 _ _ fact341 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact1142 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic31 _ _ fact342 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact1143 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic31 _ _ fact343 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact1144 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic30 _ _ fact344 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact1145 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic81 _ _ _ fact345 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact1146 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic31 _ _ fact346 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact1147 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic31 _ _ fact347 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact1148 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic6 _ _ fact348 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact1149 : ¬(CompactSpace (sp21)) :=
  propLogic31 _ _ fact349 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact1150 : LocallyCompactSpace (sp21) :=
  propLogic6 _ _ fact350 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact1151 : ¬(PrespectralSpace (sp21)) :=
  propLogic31 _ _ fact351 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact1152 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic6 _ _ fact352 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact1153 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic31 _ _ fact353 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact1154 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2498 : Nonempty (sp43) := condition1137
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact1155 : ¬(Finite (sp21)) :=
  propLogic31 _ _ fact355 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact1156 : ¬(Countable (sp21)) :=
  propLogic31 _ _ fact356 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact1157 : FirstCountableTopology (sp21) :=
  propLogic6 _ _ fact357 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact1158 : ¬(SecondCountableTopology (sp21)) :=
  propLogic31 _ _ fact358 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact1159 : BaireSpace (sp21) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact1160 : T0Space (sp21) :=
  propLogic6 _ _ fact360 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact1161 : TopologyByExample.TDSpace (sp47) :=
  propLogic6 _ _ fact385 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact1162 : ¬(T1Space (sp47)) :=
  have _h2515 : Nonempty (sp67) := condition435
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact1163 : ¬(TopologyByExample.KCSpace (sp47)) :=
  have _h2518 : Nonempty (sp67) := condition435
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact1164 : ¬(T2Space (sp47)) :=
  have _h2521 : Nonempty (sp67) := condition435
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact1165 : TopologyByExample.DSpace (sp47) :=
  propLogic6 _ _ fact389 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact1166 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic31 _ _ fact390 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact1167 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic31 _ _ fact391 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact1168 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic30 _ _ fact392 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact1169 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic81 _ _ _ fact393 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact1170 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic31 _ _ fact394 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact1171 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic31 _ _ fact395 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact1172 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic6 _ _ fact396 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact1173 : ¬(CompactSpace (sp47)) :=
  propLogic31 _ _ fact397 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact1174 : LocallyCompactSpace (sp47) :=
  propLogic6 _ _ fact398 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact1175 : ¬(PrespectralSpace (sp47)) :=
  propLogic31 _ _ fact399 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact1176 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic6 _ _ fact400 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact1177 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic31 _ _ fact401 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact1178 : ¬(ZeroDimensionalSpace (sp47)) :=
  have _h2550 : Nonempty (sp67) := condition435
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact1179 : ¬(Finite (sp47)) :=
  propLogic31 _ _ fact403 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact1180 : ¬(Countable (sp47)) :=
  propLogic31 _ _ fact404 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact1181 : FirstCountableTopology (sp47) :=
  propLogic6 _ _ fact405 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact1182 : ¬(SecondCountableTopology (sp47)) :=
  propLogic31 _ _ fact406 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact1183 : BaireSpace (sp47) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact1184 : T0Space (sp47) :=
  propLogic6 _ _ fact408 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact1185 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic51 _ _ _ Shared03.fact116 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1186 : ¬(T1Space (sp59)) :=
  propLogic51 _ _ _ Shared02.fact697 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1187 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic51 _ _ _ Shared02.fact917 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1188 : ¬(T2Space (sp59)) :=
  propLogic51 _ _ _ Shared02.fact931 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1189 : TopologyByExample.DSpace (sp59) :=
  propLogic57 _ _ _ fact242 Shared03.fact782 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1190 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic57 _ _ _ fact1037 Shared03.fact784 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1191 : TopologyByExample.SoberSpace (sp59) :=
  propLogic57 _ _ _ fact1039 Shared03.fact783 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1192 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic55 _ _ _ Shared01.fact397 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1193 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic55 _ _ _ Shared01.fact419 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1194 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic55 _ _ _ Shared01.fact404 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1195 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic55 _ _ _ Shared01.fact406 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1196 : TopologyByExample.CoreCompactSpace (sp59) :=
  propLogic57 _ _ _ Shared02.fact1069 Shared03.fact148 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1197 : ¬(CompactSpace (sp59)) :=
  propLogic55 _ _ _ Shared01.fact408 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1198 : LocallyCompactSpace (sp59) :=
  propLogic57 _ _ _ Shared02.fact1068 Shared03.fact147 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1199 : ¬(PrespectralSpace (sp59)) :=
  propLogic55 _ _ _ Shared01.fact403 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1200 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic57 _ _ _ Shared02.fact1059 Shared02.fact19 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1201 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic55 _ _ _ Shared01.fact418 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1202 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic55 _ _ _ Shared01.fact402 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1203 : ¬(Finite (sp59)) :=
  propLogic55 _ _ _ Shared01.fact416 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1204 : ¬(Countable (sp59)) :=
  propLogic55 _ _ _ Shared01.fact415 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1205 : FirstCountableTopology (sp59) :=
  propLogic57 _ _ _ Shared02.fact1077 Shared03.fact802 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1206 : ¬(SecondCountableTopology (sp59)) :=
  propLogic55 _ _ _ Shared02.fact1087 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1207 : BaireSpace (sp59) :=
  propLogic57 _ _ _ fact1058 Shared00.fact337 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1208 : T0Space (sp59) :=
  propLogic57 _ _ _ Shared02.fact1094 Shared03.fact115 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1209 : TopologyByExample.TDSpace (sp63) :=
  propLogic20 _ _ Shared01.fact405 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1210 : ¬(T1Space (sp63)) :=
  have _h2615 : Nonempty TopologyByExample.LongRay := condition288
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1211 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2618 : Nonempty TopologyByExample.LongRay := condition288
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1212 : ¬(T2Space (sp63)) :=
  have _h2621 : Nonempty TopologyByExample.LongRay := condition288
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1213 : TopologyByExample.DSpace (sp63) :=
  propLogic20 _ _ fact242 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1214 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic20 _ _ fact1037 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1215 : TopologyByExample.SoberSpace (sp63) :=
  propLogic20 _ _ fact1039 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1216 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic17 _ _ Shared01.fact397 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1217 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic98 _ _ _ Shared01.fact419 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1218 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic18 _ _ Shared01.fact404 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1219 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic18 _ _ Shared01.fact406 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1220 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic20 _ _ Shared02.fact1069 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1221 : ¬(CompactSpace (sp63)) :=
  propLogic18 _ _ Shared01.fact408 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1222 : LocallyCompactSpace (sp63) :=
  propLogic20 _ _ Shared02.fact1068 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1223 : ¬(PrespectralSpace (sp63)) :=
  propLogic18 _ _ Shared01.fact403 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1224 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic20 _ _ Shared02.fact1059 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1225 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic18 _ _ Shared01.fact418 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1226 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2650 : Nonempty TopologyByExample.LongRay := condition288
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1227 : ¬(Finite (sp63)) :=
  propLogic18 _ _ Shared01.fact416 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1228 : ¬(Countable (sp63)) :=
  propLogic18 _ _ Shared01.fact415 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1229 : FirstCountableTopology (sp63) :=
  propLogic20 _ _ Shared02.fact1077 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1230 : ¬(SecondCountableTopology (sp63)) :=
  propLogic18 _ _ Shared02.fact1087 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1231 : BaireSpace (sp63) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1232 : T0Space (sp63) :=
  propLogic20 _ _ Shared02.fact1094 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1233 : TopologyByExample.TDSpace (sp65) :=
  propLogic6 _ _ Shared01.fact405 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1234 : ¬(T1Space (sp65)) :=
  have _h2667 : Nonempty TopologyByExample.LongRay := condition288
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1235 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2670 : Nonempty TopologyByExample.LongRay := condition288
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1236 : ¬(T2Space (sp65)) :=
  have _h2673 : Nonempty TopologyByExample.LongRay := condition288
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1237 : TopologyByExample.DSpace (sp65) :=
  propLogic6 _ _ fact242 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1238 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic6 _ _ fact1037 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1239 : TopologyByExample.SoberSpace (sp65) :=
  propLogic6 _ _ fact1039 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1240 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic31 _ _ Shared01.fact397 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1241 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic31 _ _ Shared01.fact419 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1242 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic31 _ _ Shared01.fact404 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1243 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic31 _ _ Shared01.fact406 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1244 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic6 _ _ Shared02.fact1069 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1245 : CompactSpace (sp65) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1246 : LocallyCompactSpace (sp65) :=
  propLogic6 _ _ Shared02.fact1068 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1247 : ¬(PrespectralSpace (sp65)) :=
  propLogic31 _ _ Shared01.fact403 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1248 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic6 _ _ Shared02.fact1059 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1249 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic31 _ _ Shared01.fact418 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1250 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2702 : Nonempty TopologyByExample.LongRay := condition288
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1251 : ¬(Finite (sp65)) :=
  propLogic31 _ _ Shared01.fact416 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1252 : ¬(Countable (sp65)) :=
  propLogic31 _ _ Shared01.fact415 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1253 : FirstCountableTopology (sp65) :=
  propLogic6 _ _ Shared02.fact1077 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1254 : ¬(SecondCountableTopology (sp65)) :=
  propLogic31 _ _ Shared02.fact1087 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1255 : BaireSpace (sp65) :=
  propLogic6 _ _ fact1058 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1256 : T0Space (sp65) :=
  propLogic6 _ _ Shared02.fact1094 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1257 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact927 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1258 : ¬(T1Space (sp32)) :=
  propLogic67 _ _ _ Shared02.fact930 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1259 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact918 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1260 : ¬(T2Space (sp32)) :=
  propLogic67 _ _ _ Shared02.fact932 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1261 : TopologyByExample.DSpace (sp32) :=
  propLogic73 _ _ _ Shared01.fact379 Shared02.fact912 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1262 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic73 _ _ _ Shared01.fact389 Shared02.fact933 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1263 : TopologyByExample.SoberSpace (sp32) :=
  propLogic73 _ _ _ Shared01.fact374 Shared02.fact926 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1264 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic65 _ _ _ Shared01.fact360 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1265 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact387 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1266 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact366 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1267 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact365 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1268 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact375 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1269 : ¬(CompactSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact370 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1270 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact364 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1271 : ¬(PrespectralSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact371 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1272 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic67 _ _ _ Shared02.fact899 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1273 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact385 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1274 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic65 _ _ _ Shared01.fact390 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1275 : ¬(Finite (sp32)) :=
  propLogic65 _ _ _ Shared01.fact381 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1276 : ¬(Countable (sp32)) :=
  propLogic65 _ _ _ Shared01.fact378 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1277 : FirstCountableTopology (sp32) :=
  propLogic73 _ _ _ Shared01.fact383 Shared02.fact916 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1278 : SecondCountableTopology (sp32) :=
  propLogic73 _ _ _ Shared01.fact382 Shared02.fact924 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1279 : BaireSpace (sp32) :=
  propLogic73 _ _ _ Shared01.fact367 Shared02.fact892 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1280 : T0Space (sp32) :=
  propLogic73 _ _ _ Shared01.fact388 Shared02.fact929 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1281 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic31 _ _ fact1257 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1282 : Nonempty TopologyByExample.Telophase := by
  have h2769 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2769
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1283 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2770 : Nonempty TopologyByExample.Telophase := condition1282
  let : Nonempty TopologyByExample.Telophase := h2770
  have h2771 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  let : Nonempty TopologyByExample.NatTopScottSpace := h2771
  have h2768 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2768
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1284 : Nonempty (sp32) := by
  have h2772 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1283
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2772
  have h2767 : Nonempty (sp32) := inferInstance
  exact h2767
private theorem fact1285 : ¬(T1Space (sp14)) :=
  have _h2773 : Nonempty (sp32) := condition1284
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact1286 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2776 : Nonempty (sp32) := condition1284
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact1287 : ¬(T2Space (sp14)) :=
  have _h2779 : Nonempty (sp32) := condition1284
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact1288 : TopologyByExample.DSpace (sp14) :=
  propLogic6 _ _ fact1261 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact1289 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic6 _ _ fact1262 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact1290 : TopologyByExample.SoberSpace (sp14) :=
  propLogic6 _ _ fact1263 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact1291 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic31 _ _ fact1264 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact1292 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic31 _ _ fact1265 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact1293 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic31 _ _ fact1266 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact1294 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic31 _ _ fact1267 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact1295 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic31 _ _ fact1268 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact1296 : CompactSpace (sp14) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact1297 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic31 _ _ fact1270 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact1298 : ¬(PrespectralSpace (sp14)) :=
  propLogic31 _ _ fact1271 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact1299 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic31 _ _ fact1272 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact1300 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic31 _ _ fact1273 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact1301 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2808 : Nonempty (sp32) := condition1284
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1302 : ¬(Finite (sp14)) :=
  propLogic31 _ _ fact1275 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact1303 : ¬(Countable (sp14)) :=
  propLogic31 _ _ fact1276 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact1304 : FirstCountableTopology (sp14) :=
  propLogic6 _ _ fact1277 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact1305 : SecondCountableTopology (sp14) :=
  propLogic6 _ _ fact1278 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact1306 : BaireSpace (sp14) :=
  propLogic6 _ _ fact1279 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact1307 : T0Space (sp14) :=
  propLogic6 _ _ fact1280 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact1308 : TopologyByExample.TDSpace (sp26) :=
  propLogic6 _ _ fact30 («conditional_rule.closed-extension-t-d» (X := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1309 : Nonempty (sp52) := by
  have h2826 : Nonempty (sp69) := condition32
  let : Nonempty (sp69) := h2826
  have h2827 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h2827
  have h2825 : Nonempty (sp52) := inferInstance
  exact h2825
private theorem fact1310 : ¬(T1Space (sp26)) :=
  have _h2828 : Nonempty (sp52) := condition1309
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp52)))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp26)) :=
  have _h2831 : Nonempty (sp52) := condition1309
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp52)))
private theorem fact1312 : ¬(T2Space (sp26)) :=
  have _h2834 : Nonempty (sp52) := condition1309
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp52)))
private theorem fact1313 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic31 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp52)))
private theorem fact1314 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic31 _ _ fact42 («conditional_rule.closed-extension-well-filtered» (X := (sp52)))
private theorem fact1315 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic31 _ _ fact44 («conditional_rule.closed-extension-sober» (X := (sp52)))
private theorem fact1316 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic30 _ _ fact459 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp52)))
private theorem fact1317 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic81 _ _ _ fact460 («conditional_rule.closed-extension-scott» (X := (sp52)))
private theorem fact1318 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic31 _ _ fact461 («conditional_rule.closed-extension-b-space» (X := (sp52)))
private theorem fact1319 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic31 _ _ fact462 («conditional_rule.closed-extension-c-space» (X := (sp52)))
private theorem fact1320 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic6 _ _ fact70 («conditional_rule.closed-extension-core-compact» (X := (sp52)))
private theorem fact1321 : ¬(CompactSpace (sp26)) :=
  propLogic31 _ _ fact72 («conditional_rule.closed-extension-compact» (X := (sp52)))
private theorem fact1322 : LocallyCompactSpace (sp26) :=
  propLogic6 _ _ fact74 («conditional_rule.closed-extension-locally-compact» (X := (sp52)))
private theorem fact1323 : ¬(PrespectralSpace (sp26)) :=
  propLogic31 _ _ fact463 («conditional_rule.closed-extension-compact-open-basis» (X := (sp52)))
private theorem fact1324 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic31 _ _ fact77 («conditional_rule.closed-extension-coherent» (X := (sp52)))
private theorem fact1325 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic31 _ _ fact464 («conditional_rule.closed-extension-noetherian» (X := (sp52)))
private theorem fact1326 : ¬(ZeroDimensionalSpace (sp26)) :=
  have _h2863 : Nonempty (sp52) := condition1309
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp52)))
private theorem fact1327 : ¬(Finite (sp26)) :=
  propLogic31 _ _ fact466 («conditional_rule.closed-extension-finite» (X := (sp52)))
private theorem fact1328 : ¬(Countable (sp26)) :=
  propLogic31 _ _ fact467 («conditional_rule.closed-extension-countable» (X := (sp52)))
private theorem fact1329 : FirstCountableTopology (sp26) :=
  propLogic6 _ _ fact469 («conditional_rule.closed-extension-first-countable» (X := (sp52)))
private theorem fact1330 : SecondCountableTopology (sp26) :=
  propLogic6 _ _ fact471 («conditional_rule.closed-extension-second-countable» (X := (sp52)))
private theorem fact1331 : BaireSpace (sp26) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp52)))
private theorem fact1332 : T0Space (sp26) :=
  propLogic6 _ _ fact105 («conditional_rule.closed-extension-t0» (X := (sp52)))
private theorem fact1333 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic31 _ _ fact472 («conditional_rule.closed-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1334 : Nonempty (sp30) := by
  have h2881 : Nonempty (sp69) := condition32
  let : Nonempty (sp69) := h2881
  have h2880 : Nonempty (sp30) := inferInstance
  exact h2880
private theorem fact1335 : ¬(T1Space (sp11)) :=
  have _h2882 : Nonempty (sp30) := condition1334
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1336 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2885 : Nonempty (sp30) := condition1334
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1337 : ¬(T2Space (sp11)) :=
  have _h2888 : Nonempty (sp30) := condition1334
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1338 : TopologyByExample.DSpace (sp11) :=
  propLogic6 _ _ fact476 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1339 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic31 _ _ fact477 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1340 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic31 _ _ fact478 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1341 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic30 _ _ fact479 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1342 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic81 _ _ _ fact480 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1343 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic31 _ _ fact481 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1344 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic31 _ _ fact482 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1345 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic6 _ _ fact483 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1346 : ¬(CompactSpace (sp11)) :=
  propLogic31 _ _ fact484 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1347 : LocallyCompactSpace (sp11) :=
  propLogic6 _ _ fact485 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1348 : ¬(PrespectralSpace (sp11)) :=
  propLogic31 _ _ fact486 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1349 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic31 _ _ fact487 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1350 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic31 _ _ fact488 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1351 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2917 : Nonempty (sp30) := condition1334
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1352 : ¬(Finite (sp11)) :=
  propLogic31 _ _ fact490 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1353 : ¬(Countable (sp11)) :=
  propLogic31 _ _ fact491 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1354 : FirstCountableTopology (sp11) :=
  propLogic6 _ _ fact492 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1355 : SecondCountableTopology (sp11) :=
  propLogic6 _ _ fact493 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1356 : BaireSpace (sp11) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1357 : T0Space (sp11) :=
  propLogic6 _ _ fact495 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1358 : ¬(TopologyByExample.TDSpace (sp50)) :=
  have _h2932 : Nonempty (sp69) := condition32
  have _h2933 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic51 _ _ _ Shared03.fact116 («conditional_rule.product-t-d» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1359 : ¬(T1Space (sp50)) :=
  have _h2936 : Nonempty (sp69) := condition32
  have _h2937 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic51 _ _ _ Shared02.fact697 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1360 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2940 : Nonempty (sp69) := condition32
  have _h2941 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic58 _ _ _ Shared02.fact307 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1361 : ¬(T2Space (sp50)) :=
  have _h2944 : Nonempty (sp69) := condition32
  have _h2945 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic55 _ _ _ Shared02.fact311 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1362 : TopologyByExample.DSpace (sp50) :=
  propLogic9 _ _ _ Shared02.fact304 Shared03.fact782 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1363 : TopologyByExample.SoberSpace (sp50) :=
  propLogic9 _ _ _ Shared02.fact309 Shared03.fact783 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1364 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic4 _ _ fact1363 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact1365 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h2954 : Nonempty (sp69) := condition32
  have _h2955 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic55 _ _ _ Shared02.fact288 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1366 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h2958 : Nonempty (sp69) := condition32
  have _h2959 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic56 _ _ _ _ _ Shared02.fact308 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1367 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h2962 : Nonempty (sp69) := condition32
  have _h2963 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic55 _ _ _ Shared02.fact287 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1368 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h2966 : Nonempty (sp69) := condition32
  have _h2967 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic55 _ _ _ Shared02.fact293 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1369 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic9 _ _ _ Shared02.fact301 Shared03.fact148 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1370 : ¬(CompactSpace (sp50)) :=
  have _h2972 : Nonempty (sp69) := condition32
  have _h2973 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic55 _ _ _ Shared02.fact297 («conditional_rule.product-compact» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1371 : LocallyCompactSpace (sp50) :=
  propLogic9 _ _ _ Shared02.fact300 Shared03.fact147 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1372 : ¬(PrespectralSpace (sp50)) :=
  have _h2978 : Nonempty (sp69) := condition32
  have _h2979 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic55 _ _ _ Shared02.fact286 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1373 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h2982 : Nonempty (sp69) := condition32
  have _h2983 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic61 _ _ _ _ _ Shared02.fact294 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1374 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h2986 : Nonempty (sp69) := condition32
  have _h2987 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic55 _ _ _ Shared02.fact305 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1375 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2990 : Nonempty (sp69) := condition32
  have _h2991 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic55 _ _ _ Shared02.fact312 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1376 : ¬(Finite (sp50)) :=
  have _h2994 : Nonempty (sp69) := condition32
  have _h2995 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic55 _ _ _ Shared02.fact306 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1377 : ¬(Countable (sp50)) :=
  have _h2998 : Nonempty (sp69) := condition32
  have _h2999 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic55 _ _ _ Shared02.fact303 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1378 : FirstCountableTopology (sp50) :=
  propLogic9 _ _ _ fact468 Shared03.fact802 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1379 : SecondCountableTopology (sp50) :=
  propLogic9 _ _ _ fact470 Shared03.fact801 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1380 : BaireSpace (sp50) :=
  have _h3006 : Nonempty (sp69) := condition32
  have _h3007 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  propLogic60 _ _ _ _ _ _ _ Shared02.fact290 Shared03.fact147 Shared03.fact784 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1381 : T0Space (sp50) :=
  propLogic9 _ _ _ Shared02.fact310 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1382 : TopologyByExample.TDSpace (sp55) :=
  propLogic20 _ _ Shared02.fact292 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1383 : ¬(T1Space (sp55)) :=
  have _h3014 : Nonempty (sp69) := condition32
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1384 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h3017 : Nonempty (sp69) := condition32
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1385 : ¬(T2Space (sp55)) :=
  have _h3020 : Nonempty (sp69) := condition32
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1386 : TopologyByExample.DSpace (sp55) :=
  propLogic20 _ _ Shared02.fact304 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1387 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic20 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1388 : TopologyByExample.SoberSpace (sp55) :=
  propLogic20 _ _ Shared02.fact309 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1389 : ¬(AlexandrovDiscrete (sp55)) :=
  propLogic17 _ _ Shared02.fact288 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1390 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  propLogic98 _ _ _ Shared02.fact308 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1391 : ¬(TopologyByExample.BSpace (sp55)) :=
  propLogic18 _ _ Shared02.fact287 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1392 : ¬(TopologyByExample.CSpace (sp55)) :=
  propLogic18 _ _ Shared02.fact293 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1393 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic20 _ _ Shared02.fact301 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1394 : ¬(CompactSpace (sp55)) :=
  propLogic18 _ _ Shared02.fact297 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1395 : LocallyCompactSpace (sp55) :=
  propLogic20 _ _ Shared02.fact300 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1396 : ¬(PrespectralSpace (sp55)) :=
  propLogic18 _ _ Shared02.fact286 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1397 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  propLogic18 _ _ Shared02.fact294 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1398 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  propLogic18 _ _ Shared02.fact305 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1399 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h3049 : Nonempty (sp69) := condition32
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1400 : ¬(Finite (sp55)) :=
  propLogic18 _ _ Shared02.fact306 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1401 : ¬(Countable (sp55)) :=
  propLogic18 _ _ Shared02.fact303 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1402 : FirstCountableTopology (sp55) :=
  propLogic20 _ _ fact468 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1403 : SecondCountableTopology (sp55) :=
  propLogic20 _ _ fact470 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1404 : BaireSpace (sp55) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1405 : T0Space (sp55) :=
  propLogic20 _ _ Shared02.fact310 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1406 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic31 _ _ fact544 («conditional_rule.closed-extension-t-d» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1407 : Nonempty (CofiniteTopology ℕ) := by
  have h3069 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3069
  have h3068 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3069
    exact (inferInstance))
  exact h3068
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1408 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3070 : Nonempty (CofiniteTopology ℕ) := condition1407
  let : Nonempty (CofiniteTopology ℕ) := h3070
  have h3071 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  let : Nonempty TopologyByExample.NatTopScottSpace := h3071
  have h3067 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3067
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1409 : Nonempty (sp10) := by
  have h3072 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1408
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3072
  have h3066 : Nonempty (sp10) := inferInstance
  exact h3066
private theorem fact1410 : ¬(T1Space (sp1)) :=
  have _h3073 : Nonempty (sp10) := condition1409
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact1411 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3076 : Nonempty (sp10) := condition1409
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact1412 : ¬(T2Space (sp1)) :=
  have _h3079 : Nonempty (sp10) := condition1409
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact1413 : TopologyByExample.DSpace (sp1) :=
  propLogic6 _ _ fact549 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1414 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic31 _ _ fact550 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1415 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic31 _ _ fact551 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1416 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic30 _ _ fact552 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1417 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic81 _ _ _ fact553 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1418 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic31 _ _ fact554 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1419 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic31 _ _ fact555 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1420 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic6 _ _ fact557 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1421 : ¬(CompactSpace (sp1)) :=
  propLogic31 _ _ fact561 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1422 : LocallyCompactSpace (sp1) :=
  propLogic6 _ _ fact563 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1423 : PrespectralSpace (sp1) :=
  propLogic6 _ _ fact565 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1424 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic31 _ _ fact567 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1425 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic31 _ _ fact569 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1426 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3108 : Nonempty (sp10) := condition1409
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact1427 : ¬(Finite (sp1)) :=
  propLogic31 _ _ fact571 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1428 : ¬(Countable (sp1)) :=
  propLogic31 _ _ fact573 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1429 : FirstCountableTopology (sp1) :=
  propLogic6 _ _ fact575 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1430 : SecondCountableTopology (sp1) :=
  propLogic6 _ _ fact577 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1431 : BaireSpace (sp1) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1432 : T0Space (sp1) :=
  propLogic6 _ _ fact580 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1433 : TopologyByExample.TDSpace (sp13) :=
  propLogic6 _ _ fact581 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1434 : Nonempty (sp33) := by
  have h3126 : Nonempty TopologyByExample.KhalimskyLine := condition558
  let : Nonempty TopologyByExample.KhalimskyLine := h3126
  have h3125 : Nonempty (sp33) := inferInstance
  exact h3125
private theorem fact1435 : ¬(T1Space (sp13)) :=
  have _h3127 : Nonempty (sp33) := condition1434
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1436 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3130 : Nonempty (sp33) := condition1434
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1437 : ¬(T2Space (sp13)) :=
  have _h3133 : Nonempty (sp33) := condition1434
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1438 : TopologyByExample.DSpace (sp13) :=
  propLogic6 _ _ fact585 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1439 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic31 _ _ fact586 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1440 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic31 _ _ fact587 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1441 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic30 _ _ fact588 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1442 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic81 _ _ _ fact589 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1443 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic31 _ _ fact590 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1444 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic31 _ _ fact591 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1445 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic6 _ _ fact592 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1446 : ¬(CompactSpace (sp13)) :=
  propLogic31 _ _ fact593 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1447 : LocallyCompactSpace (sp13) :=
  propLogic6 _ _ fact594 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1448 : PrespectralSpace (sp13) :=
  propLogic6 _ _ fact595 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1449 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic31 _ _ fact596 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1450 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic31 _ _ fact597 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1451 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3162 : Nonempty (sp33) := condition1434
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1452 : ¬(Finite (sp13)) :=
  propLogic31 _ _ fact599 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1453 : ¬(Countable (sp13)) :=
  propLogic31 _ _ fact600 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1454 : FirstCountableTopology (sp13) :=
  propLogic6 _ _ fact601 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1455 : SecondCountableTopology (sp13) :=
  propLogic6 _ _ fact602 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1456 : BaireSpace (sp13) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1457 : T0Space (sp13) :=
  propLogic6 _ _ fact604 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1458 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic77 _ _ _ Shared03.fact116 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1459 : ¬(T1Space (sp24)) :=
  propLogic77 _ _ _ Shared02.fact697 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1460 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic77 _ _ _ Shared02.fact917 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1461 : ¬(T2Space (sp24)) :=
  propLogic77 _ _ _ Shared02.fact931 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1462 : TopologyByExample.DSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact782 fact548 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1463 : TopologyByExample.SoberSpace (sp51) :=
  propLogic10 _ _ _ Shared03.fact276 Shared01.fact783 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1464 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic4 _ _ fact1463 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp51)))
private theorem fact1465 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact784 fact1464 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1466 : TopologyByExample.SoberSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact783 fact1463 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1467 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic77 _ _ _ Shared03.fact117 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1468 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h3198 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h3199 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic71 _ _ _ _ _ Shared03.fact512 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1469 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic75 _ _ _ fact1468 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1470 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h3204 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h3205 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic67 _ _ _ Shared03.fact485 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1471 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic75 _ _ _ fact1470 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1472 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h3210 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h3211 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic67 _ _ _ Shared03.fact484 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1473 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic75 _ _ _ fact1472 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1474 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact148 fact556 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1475 : ¬(CompactSpace (sp24)) :=
  propLogic75 _ _ _ fact560 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1476 : LocallyCompactSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact147 fact562 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1477 : PrespectralSpace (sp24) :=
  propLogic76 _ _ _ Shared03.fact790 fact564 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1478 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic75 _ _ _ fact566 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1479 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic75 _ _ _ fact568 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1480 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic77 _ _ _ Shared02.fact935 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1481 : ¬(Finite (sp24)) :=
  propLogic77 _ _ _ Shared03.fact177 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1482 : ¬(Countable (sp24)) :=
  propLogic75 _ _ _ fact572 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1483 : FirstCountableTopology (sp24) :=
  propLogic76 _ _ _ Shared03.fact802 fact574 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1484 : SecondCountableTopology (sp24) :=
  propLogic76 _ _ _ Shared03.fact801 fact576 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1485 : BaireSpace (sp51) :=
  have _h3238 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h3239 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic89 _ _ _ _ _ _ _ Shared03.fact258 Shared03.fact462 Shared01.fact784 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1486 : BaireSpace (sp24) :=
  propLogic76 _ _ _ Shared00.fact337 fact1485 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1487 : T0Space (sp24) :=
  propLogic76 _ _ _ Shared03.fact115 fact579 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp51)))
private theorem fact1488 : TopologyByExample.TDSpace (sp51) :=
  propLogic10 _ _ _ Shared03.fact278 Shared03.fact472 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1489 : ¬(T1Space (sp51)) :=
  have _h3247 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h3248 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic65 _ _ _ Shared03.fact280 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1490 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h3251 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h3252 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic66 _ _ _ Shared03.fact507 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1491 : ¬(T2Space (sp51)) :=
  have _h3255 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h3256 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic67 _ _ _ Shared03.fact524 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1492 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h3259 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h3260 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic67 _ _ _ Shared03.fact482 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1493 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h3263 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h3264 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic67 _ _ _ Shared03.fact480 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1494 : ¬(Finite (sp51)) :=
  have _h3267 : Nonempty TopologyByExample.KhalimskyLine := condition558
  have _h3268 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition559
  propLogic67 _ _ _ Shared03.fact501 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1495 : TopologyByExample.TDSpace (sp64) :=
  propLogic6 _ _ Shared03.fact305 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.MetricFan)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1496 : Nonempty TopologyByExample.MetricFan := by
  have h3273 : Nonempty TopologyByExample.MetricFan := inferInstance
  exact h3273
private theorem fact1497 : ¬(T1Space (sp64)) :=
  have _h3274 : Nonempty TopologyByExample.MetricFan := condition1496
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.MetricFan)))
private theorem fact1498 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3277 : Nonempty TopologyByExample.MetricFan := condition1496
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1499 : ¬(T2Space (sp64)) :=
  have _h3280 : Nonempty TopologyByExample.MetricFan := condition1496
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.MetricFan)))
private theorem fact1500 : TopologyByExample.DSpace (sp64) :=
  propLogic6 _ _ Shared03.fact301 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1501 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic6 _ _ Shared03.fact309 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.MetricFan)))
private theorem fact1502 : TopologyByExample.SoberSpace (sp64) :=
  propLogic6 _ _ Shared03.fact297 («conditional_rule.open-extension-sober» (X := (TopologyByExample.MetricFan)))
private theorem fact1503 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic31 _ _ Shared03.fact284 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.MetricFan)))
private theorem fact1504 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic31 _ _ Shared03.fact306 («conditional_rule.open-extension-scott» (X := (TopologyByExample.MetricFan)))
private theorem fact1505 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic31 _ _ Shared03.fact287 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1506 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic31 _ _ Shared03.fact286 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.MetricFan)))
private theorem fact1507 : ¬(TopologyByExample.CoreCompactSpace (sp64)) :=
  propLogic31 _ _ Shared03.fact298 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1508 : CompactSpace (sp64) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1509 : ¬(LocallyCompactSpace (sp64)) :=
  propLogic31 _ _ Shared03.fact283 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.MetricFan)))
private theorem fact1510 : ¬(PrespectralSpace (sp64)) :=
  propLogic31 _ _ Shared03.fact296 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.MetricFan)))
private theorem fact1511 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic6 _ _ Shared03.fact293 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.MetricFan)))
private theorem fact1512 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic31 _ _ Shared03.fact304 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.MetricFan)))
private theorem fact1513 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3309 : Nonempty TopologyByExample.MetricFan := condition1496
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.MetricFan)))
private theorem fact1514 : ¬(Finite (sp64)) :=
  propLogic31 _ _ Shared03.fact302 («conditional_rule.open-extension-finite» (X := (TopologyByExample.MetricFan)))
private theorem fact1515 : Countable (sp64) :=
  propLogic6 _ _ Shared03.fact299 («conditional_rule.open-extension-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1516 : FirstCountableTopology (sp64) :=
  propLogic6 _ _ Shared03.fact303 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1517 : SecondCountableTopology (sp64) :=
  propLogic6 _ _ Shared03.fact307 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.MetricFan)))
private theorem fact1518 : BaireSpace (sp64) :=
  propLogic6 _ _ Shared03.fact289 («conditional_rule.open-extension-baire» (X := (TopologyByExample.MetricFan)))
private theorem fact1519 : T0Space (sp64) :=
  propLogic6 _ _ Shared03.fact308 («conditional_rule.open-extension-t0» (X := (TopologyByExample.MetricFan)))
private theorem fact1520 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic31 _ _ fact623 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1521 : Nonempty (sp15) := by
  have h3327 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  let : Nonempty TopologyByExample.NatTopScottSpace := h3327
  have h3326 : Nonempty (sp15) := inferInstance
  exact h3326
private theorem fact1522 : ¬(T1Space (sp2)) :=
  have _h3328 : Nonempty (sp15) := condition1521
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1523 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3331 : Nonempty (sp15) := condition1521
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1524 : ¬(T2Space (sp2)) :=
  have _h3334 : Nonempty (sp15) := condition1521
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1525 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic31 _ _ fact628 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1526 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic31 _ _ fact630 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1527 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic31 _ _ fact632 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1528 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic30 _ _ fact633 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1529 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic81 _ _ _ fact635 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1530 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic31 _ _ fact637 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1531 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic31 _ _ fact639 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1532 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic6 _ _ fact641 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1533 : ¬(CompactSpace (sp2)) :=
  propLogic31 _ _ fact643 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1534 : LocallyCompactSpace (sp2) :=
  propLogic6 _ _ fact645 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1535 : PrespectralSpace (sp2) :=
  propLogic6 _ _ fact647 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1536 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic6 _ _ fact649 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1537 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic31 _ _ fact651 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1538 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3363 : Nonempty (sp15) := condition1521
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1539 : ¬(Finite (sp2)) :=
  propLogic31 _ _ fact653 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1540 : Countable (sp2) :=
  propLogic6 _ _ fact655 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1541 : FirstCountableTopology (sp2) :=
  propLogic6 _ _ fact657 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1542 : SecondCountableTopology (sp2) :=
  propLogic6 _ _ fact659 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1543 : BaireSpace (sp2) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1544 : T0Space (sp2) :=
  propLogic6 _ _ fact663 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1545 : TopologyByExample.TDSpace (sp19) :=
  propLogic6 _ _ fact664 («conditional_rule.closed-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1546 : Nonempty (sp41) := by
  have h3381 : Nonempty TopologyByExample.KhalimskyLine := condition558
  let : Nonempty TopologyByExample.KhalimskyLine := h3381
  have h3380 : Nonempty (sp41) := inferInstance
  exact h3380
private theorem fact1547 : ¬(T1Space (sp19)) :=
  have _h3382 : Nonempty (sp41) := condition1546
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1548 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h3385 : Nonempty (sp41) := condition1546
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1549 : ¬(T2Space (sp19)) :=
  have _h3388 : Nonempty (sp41) := condition1546
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1550 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic31 _ _ fact627 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1551 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic31 _ _ fact629 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1552 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic31 _ _ fact631 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1553 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic30 _ _ fact668 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1554 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic81 _ _ _ fact634 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1555 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic31 _ _ fact636 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1556 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic31 _ _ fact638 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1557 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic6 _ _ fact640 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1558 : ¬(CompactSpace (sp19)) :=
  propLogic31 _ _ fact642 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1559 : LocallyCompactSpace (sp19) :=
  propLogic6 _ _ fact644 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1560 : PrespectralSpace (sp19) :=
  propLogic6 _ _ fact646 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1561 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic6 _ _ fact648 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1562 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic31 _ _ fact650 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1563 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3417 : Nonempty (sp41) := condition1546
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1564 : ¬(Finite (sp19)) :=
  propLogic31 _ _ fact670 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1565 : Countable (sp19) :=
  propLogic6 _ _ fact654 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1566 : FirstCountableTopology (sp19) :=
  propLogic6 _ _ fact656 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1567 : SecondCountableTopology (sp19) :=
  propLogic6 _ _ fact658 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1568 : BaireSpace (sp19) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1569 : T0Space (sp19) :=
  propLogic6 _ _ fact662 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1570 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic31 _ _ fact671 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1571 : ¬(T1Space (sp16)) :=
  have _h3434 : Nonempty (sp38) := condition750
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1572 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h3437 : Nonempty (sp38) := condition750
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1573 : ¬(T2Space (sp16)) :=
  have _h3440 : Nonempty (sp38) := condition750
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1574 : TopologyByExample.DSpace (sp16) :=
  propLogic6 _ _ fact675 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1575 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic31 _ _ fact676 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1576 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic31 _ _ fact677 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1577 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic30 _ _ fact678 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1578 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic81 _ _ _ fact679 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1579 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic31 _ _ fact680 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1580 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic31 _ _ fact681 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1581 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic6 _ _ fact682 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1582 : ¬(CompactSpace (sp16)) :=
  propLogic31 _ _ fact683 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1583 : LocallyCompactSpace (sp16) :=
  propLogic6 _ _ fact684 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1584 : PrespectralSpace (sp16) :=
  propLogic6 _ _ fact685 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1585 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic6 _ _ fact686 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1586 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic31 _ _ fact687 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1587 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h3469 : Nonempty (sp38) := condition750
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1588 : ¬(Finite (sp16)) :=
  propLogic31 _ _ fact689 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1589 : Countable (sp16) :=
  propLogic6 _ _ fact690 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1590 : FirstCountableTopology (sp16) :=
  propLogic6 _ _ fact691 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1591 : SecondCountableTopology (sp16) :=
  propLogic6 _ _ fact692 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1592 : BaireSpace (sp16) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1593 : T0Space (sp16) :=
  propLogic6 _ _ fact694 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1594 : TopologyByExample.TDSpace (sp42) :=
  propLogic6 _ _ fact695 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1595 : ¬(T1Space (sp42)) :=
  have _h3486 : Nonempty (sp66) := condition775
  propLogic21 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1596 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3489 : Nonempty (sp66) := condition775
  propLogic21 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1597 : ¬(T2Space (sp42)) :=
  have _h3492 : Nonempty (sp66) := condition775
  propLogic21 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1598 : TopologyByExample.DSpace (sp42) :=
  propLogic6 _ _ fact699 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1599 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic31 _ _ fact700 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1600 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic31 _ _ fact701 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1601 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic30 _ _ fact702 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1602 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic81 _ _ _ fact703 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1603 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic31 _ _ fact704 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1604 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic31 _ _ fact705 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1605 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic6 _ _ fact706 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1606 : ¬(CompactSpace (sp42)) :=
  propLogic31 _ _ fact707 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1607 : LocallyCompactSpace (sp42) :=
  propLogic6 _ _ fact708 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1608 : PrespectralSpace (sp42) :=
  propLogic6 _ _ fact709 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1609 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic6 _ _ fact710 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1610 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic31 _ _ fact711 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1611 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3521 : Nonempty (sp66) := condition775
  propLogic21 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1612 : ¬(Finite (sp42)) :=
  propLogic31 _ _ fact713 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1613 : Countable (sp42) :=
  propLogic6 _ _ fact714 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1614 : FirstCountableTopology (sp42) :=
  propLogic6 _ _ fact715 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1615 : SecondCountableTopology (sp42) :=
  propLogic6 _ _ fact716 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1616 : BaireSpace (sp42) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1617 : T0Space (sp42) :=
  propLogic6 _ _ fact718 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1618 : TopologyByExample.DSpace (sp56) :=
  propLogic73 _ _ _ Shared03.fact782 Shared03.fact264 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1619 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic73 _ _ _ Shared03.fact784 Shared03.fact282 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1620 : TopologyByExample.SoberSpace (sp56) :=
  propLogic73 _ _ _ Shared03.fact783 Shared03.fact276 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1621 : TopologyByExample.ScottTopologySpace (sp56) :=
  propLogic73 _ _ _ Shared00.fact348 Shared03.fact274 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1622 : BaireSpace (sp56) :=
  propLogic73 _ _ _ Shared00.fact337 Shared03.fact258 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1623 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic18 _ _ fact749 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1624 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact1623 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1625 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic18 _ _ fact755 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1626 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic3 _ _ fact1625 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1627 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1628 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h3558 : Nonempty (sp38) := condition750
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1629 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic17 _ _ fact1628 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1630 : ¬(T2Space (sp3)) :=
  propLogic28 _ _ _ fact1627 fact1629 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1631 : TopologyByExample.DSpace (sp3) :=
  propLogic20 _ _ fact754 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1632 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic18 _ _ fact756 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1633 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic17 _ _ fact757 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1634 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact758 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1635 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic18 _ _ fact759 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1636 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic18 _ _ fact760 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1637 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic20 _ _ fact761 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1638 : CompactSpace (sp3) :=
  propLogic20 _ _ fact762 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1639 : LocallyCompactSpace (sp3) :=
  propLogic20 _ _ fact763 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1640 : PrespectralSpace (sp3) :=
  propLogic20 _ _ fact764 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1641 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic20 _ _ fact765 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1642 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic18 _ _ fact766 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1643 : PreconnectedSpace (sp3) :=
  propLogic5 _ _ fact1627 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1644 : ¬(IndiscreteTopology (sp3)) :=
  propLogic3 _ _ fact1642 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1645 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic29 _ _ _ fact1643 fact1644 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1646 : ¬(Finite (sp3)) :=
  propLogic18 _ _ fact768 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1647 : Countable (sp3) :=
  propLogic20 _ _ fact769 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1648 : FirstCountableTopology (sp3) :=
  propLogic20 _ _ fact770 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1649 : SecondCountableTopology (sp3) :=
  propLogic20 _ _ fact771 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1650 : BaireSpace (sp3) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1651 : T0Space (sp3) :=
  propLogic20 _ _ fact773 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1652 : TopologyByExample.TDSpace (sp22) :=
  propLogic20 _ _ fact774 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1653 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic19 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact1654 : PreconnectedSpace (sp22) :=
  propLogic5 _ _ fact1653 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1655 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic19 _ («conditional_rule.closed-extension-isolated-point» (X := (sp45)))
private theorem fact1656 : PreconnectedSpace (sp45) :=
  propLogic19 _ («conditional_rule.open-extension-connected» (X := (sp66)))
private theorem fact1657 : ¬(TotallyDisconnectedSpace (sp66)) :=
  propLogic67 _ _ _ Shared01.fact222 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1658 : ¬(TopologyByExample.HasDispersionPoint (sp45)) :=
  propLogic114 _ _ fact1657 («conditional_rule.open-extension-dispersion-point» (X := (sp66)))
private theorem fact1659 : ¬(CompletelyNormalSpace (sp66)) :=
  propLogic67 _ _ _ Shared01.fact207 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1660 : ¬(CompletelyNormalSpace (sp45)) :=
  propLogic31 _ _ fact1659 («conditional_rule.open-extension-completely-normal» (X := (sp66)))
private theorem fact1661 : ¬(TopologyByExample.BiconnectedSpace (sp45)) :=
  propLogic116 _ _ _ _ fact776 fact1658 fact1660 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp45)) (h1 := h1) (h3 := h3))
private theorem fact1662 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic117 _ _ _ fact1656 fact1661 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp45)))
private theorem fact1663 : ¬(Subsingleton (sp22)) :=
  propLogic1 _ _ fact1662 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1664 : ¬(T1Space (sp22)) :=
  propLogic59 _ _ _ _ fact1654 fact1655 fact1663 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1665 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic18 _ _ fact780 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1666 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic3 _ _ fact1665 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1667 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h3637 : Nonempty (sp66) := condition775
  propLogic21 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1668 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic17 _ _ fact1667 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact1669 : ¬(T2Space (sp22)) :=
  propLogic28 _ _ _ fact1653 fact1668 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1670 : TopologyByExample.DSpace (sp22) :=
  propLogic20 _ _ fact779 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1671 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic18 _ _ fact781 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1672 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic17 _ _ fact782 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1673 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic98 _ _ _ fact783 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1674 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic18 _ _ fact784 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1675 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic18 _ _ fact785 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1676 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic20 _ _ fact786 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1677 : CompactSpace (sp22) :=
  propLogic20 _ _ fact787 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1678 : LocallyCompactSpace (sp22) :=
  propLogic20 _ _ fact788 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1679 : PrespectralSpace (sp22) :=
  propLogic20 _ _ fact789 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1680 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic20 _ _ fact790 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1681 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic18 _ _ fact791 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1682 : ¬(IndiscreteTopology (sp22)) :=
  propLogic3 _ _ fact1681 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1683 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic29 _ _ _ fact1654 fact1682 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1684 : ¬(Finite (sp22)) :=
  propLogic18 _ _ fact793 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1685 : Countable (sp22) :=
  propLogic20 _ _ fact794 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1686 : FirstCountableTopology (sp22) :=
  propLogic20 _ _ fact795 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1687 : SecondCountableTopology (sp22) :=
  propLogic20 _ _ fact796 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1688 : BaireSpace (sp22) :=
  propLogic19 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1689 : T0Space (sp22) :=
  propLogic20 _ _ fact798 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1690 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic31 _ _ Shared01.fact1166 («conditional_rule.open-extension-t-d» (X := (sp56)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1691 : Nonempty (sp56) := by
  have h3685 : Nonempty TopologyByExample.NatTopScottSpace := condition800
  let : Nonempty TopologyByExample.NatTopScottSpace := h3685
  have h3684 : Nonempty (sp56) := inferInstance
  exact h3684
private theorem fact1692 : ¬(T1Space (sp29)) :=
  have _h3686 : Nonempty (sp56) := condition1691
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (sp56)))
private theorem fact1693 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3689 : Nonempty (sp56) := condition1691
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (sp56)))
private theorem fact1694 : ¬(T2Space (sp29)) :=
  have _h3692 : Nonempty (sp56) := condition1691
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (sp56)))
private theorem fact1695 : TopologyByExample.DSpace (sp29) :=
  propLogic6 _ _ fact1618 («conditional_rule.open-extension-d-space» (X := (sp56)))
private theorem fact1696 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic6 _ _ fact1619 («conditional_rule.open-extension-well-filtered» (X := (sp56)))
private theorem fact1697 : TopologyByExample.SoberSpace (sp29) :=
  propLogic6 _ _ fact1620 («conditional_rule.open-extension-sober» (X := (sp56)))
private theorem fact1698 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic31 _ _ Shared01.fact1150 («conditional_rule.open-extension-alexandrov» (X := (sp56)))
private theorem fact1699 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic6 _ _ fact1621 («conditional_rule.open-extension-scott» (X := (sp56)))
private theorem fact1700 : TopologyByExample.BSpace (sp29) :=
  propLogic6 _ _ Shared01.fact1151 («conditional_rule.open-extension-b-space» (X := (sp56)))
private theorem fact1701 : TopologyByExample.CSpace (sp29) :=
  propLogic6 _ _ Shared01.fact1152 («conditional_rule.open-extension-c-space» (X := (sp56)))
private theorem fact1702 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic6 _ _ Shared01.fact1158 («conditional_rule.open-extension-core-compact» (X := (sp56)))
private theorem fact1703 : CompactSpace (sp29) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (sp56)))
private theorem fact1704 : LocallyCompactSpace (sp29) :=
  propLogic6 _ _ Shared01.fact1163 («conditional_rule.open-extension-locally-compact» (X := (sp56)))
private theorem fact1705 : PrespectralSpace (sp29) :=
  propLogic6 _ _ Shared01.fact1157 («conditional_rule.open-extension-compact-open-basis» (X := (sp56)))
private theorem fact1706 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic6 _ _ Shared01.fact1155 («conditional_rule.open-extension-coherent» (X := (sp56)))
private theorem fact1707 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic31 _ _ Shared01.fact1164 («conditional_rule.open-extension-noetherian» (X := (sp56)))
private theorem fact1708 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3721 : Nonempty (sp56) := condition1691
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp56)))
private theorem fact1709 : ¬(Finite (sp29)) :=
  propLogic31 _ _ Shared01.fact1160 («conditional_rule.open-extension-finite» (X := (sp56)))
private theorem fact1710 : Countable (sp29) :=
  propLogic6 _ _ Shared01.fact1159 («conditional_rule.open-extension-countable» (X := (sp56)))
private theorem fact1711 : FirstCountableTopology (sp29) :=
  propLogic6 _ _ Shared01.fact1161 («conditional_rule.open-extension-first-countable» (X := (sp56)))
private theorem fact1712 : SecondCountableTopology (sp29) :=
  propLogic6 _ _ Shared01.fact1165 («conditional_rule.open-extension-second-countable» (X := (sp56)))
private theorem fact1713 : BaireSpace (sp29) :=
  propLogic6 _ _ fact1622 («conditional_rule.open-extension-baire» (X := (sp56)))
private theorem fact1714 : T0Space (sp29) :=
  propLogic6 _ _ Shared01.fact1167 («conditional_rule.open-extension-t0» (X := (sp56)))
private theorem fact1715 : TopologyByExample.TDSpace (sp60) :=
  propLogic6 _ _ Shared03.fact278 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1716 : ¬(T1Space (sp60)) :=
  have _h3738 : Nonempty TopologyByExample.KhalimskyLine := condition558
  propLogic21 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1717 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3741 : Nonempty TopologyByExample.KhalimskyLine := condition558
  propLogic21 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1718 : ¬(T2Space (sp60)) :=
  have _h3744 : Nonempty TopologyByExample.KhalimskyLine := condition558
  propLogic21 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1719 : TopologyByExample.DSpace (sp60) :=
  propLogic6 _ _ Shared03.fact264 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1720 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic6 _ _ Shared03.fact282 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1721 : TopologyByExample.SoberSpace (sp60) :=
  propLogic6 _ _ Shared03.fact276 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1722 : AlexandrovDiscrete (sp60) :=
  propLogic6 _ _ Shared03.fact149 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1723 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic6 _ _ Shared03.fact274 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1724 : TopologyByExample.BSpace (sp60) :=
  propLogic6 _ _ Shared03.fact257 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1725 : TopologyByExample.CSpace (sp60) :=
  propLogic6 _ _ Shared03.fact260 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1726 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic6 _ _ Shared03.fact151 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1727 : CompactSpace (sp60) :=
  propLogic19 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1728 : LocallyCompactSpace (sp60) :=
  propLogic6 _ _ Shared03.fact150 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1729 : PrespectralSpace (sp60) :=
  propLogic6 _ _ Shared03.fact262 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1730 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic6 _ _ Shared03.fact261 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1731 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic31 _ _ Shared03.fact192 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1732 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3773 : Nonempty TopologyByExample.KhalimskyLine := condition558
  propLogic21 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1733 : ¬(Finite (sp60)) :=
  propLogic31 _ _ Shared03.fact265 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1734 : Countable (sp60) :=
  propLogic6 _ _ Shared03.fact164 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1735 : FirstCountableTopology (sp60) :=
  propLogic6 _ _ Shared03.fact266 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1736 : SecondCountableTopology (sp60) :=
  propLogic6 _ _ Shared03.fact275 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1737 : BaireSpace (sp60) :=
  propLogic6 _ _ Shared03.fact258 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1738 : T0Space (sp60) :=
  propLogic6 _ _ Shared03.fact212 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1739 : ZeroDimensionalSpace TopologyByExample.MetricFan :=
  propLogic14 _ _ _ Shared03.fact288 Shared03.fact290 (fun _ _ ↦ «conditional_rule.scattered-metrizable-implies-zero-dimensional» (X := (TopologyByExample.MetricFan)))
-- 10001100000000000000000: sum(line-two-origins, open-extension(free-ultrafilter-topology))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness6 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))) := ⟨fact0, fact1, fact2, fact3, fact4, fact6, fact7, fact8, fact9, fact10, fact11, fact12, fact13, fact14, fact15, fact16, fact17, fact18, fact19, fact20, fact21, fact22, fact23⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises6 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))) = (fun i ↦ (49 : Nat).testBit i.val) :=
  Core.mk_realises 49 (dec_true fact0) (dec_false fact1) (dec_false fact2) (dec_false fact3) (dec_true fact4) (dec_true fact6) (dec_false fact7) (dec_false fact8) (dec_false fact9) (dec_false fact10) (dec_false fact11) (dec_false fact12) (dec_false fact13) (dec_false fact14) (dec_false fact15) (dec_false fact16) (dec_false fact17) (dec_false fact18) (dec_false fact19) (dec_false fact20) (dec_false fact21) (dec_false fact22) (dec_false fact23)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow6 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (49 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))), inferInstance, fact24, realises6⟩
-- 10000000000101000000000: sum(long-circle, product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact31, fact35, fact37, fact39, fact41, fact43, fact45, fact48, fact50, fact61, fact63, fact71, fact73, fact75, fact76, fact78, fact83, fact84, fact87, fact92, fact97, fact100, fact102⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true fact31) (dec_false fact35) (dec_false fact37) (dec_false fact39) (dec_false fact41) (dec_false fact43) (dec_false fact45) (dec_false fact48) (dec_false fact50) (dec_false fact61) (dec_false fact63) (dec_true fact71) (dec_false fact73) (dec_true fact75) (dec_false fact76) (dec_false fact78) (dec_false fact83) (dec_false fact84) (dec_false fact87) (dec_false fact92) (dec_false fact97) (dec_false fact100) (dec_false fact102)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact106, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared02.fact1193, Shared02.fact1196, fact109, fact111, Shared02.fact1192, fact113, fact115, fact117, fact119, fact121, fact123, Shared02.fact1190, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139, fact141, fact143, fact145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared02.fact1193) (dec_false Shared02.fact1196) (dec_false fact109) (dec_false fact111) (dec_true Shared02.fact1192) (dec_false fact113) (dec_false fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_true Shared02.fact1190) (dec_false fact125) (dec_true fact127) (dec_false fact129) (dec_false fact131) (dec_false fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared02.fact1195, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact146, fact147, fact108, fact110, Shared02.fact1191, fact112, fact114, fact116, fact118, fact120, fact122, Shared02.fact1189, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact144⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact146) (dec_true fact147) (dec_false fact108) (dec_false fact110) (dec_true Shared02.fact1191) (dec_false fact112) (dec_false fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_true Shared02.fact1189) (dec_false fact124) (dec_true fact126) (dec_false fact128) (dec_false fact130) (dec_false fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared02.fact1194, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact151, fact152, fact154, fact155, fact157, fact159, fact161, fact162, fact163, fact164, fact165, fact166, fact167, fact168, fact169, fact171, fact172, fact177, fact178, fact180, fact181, fact182, fact187⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact151) (dec_true fact152) (dec_true fact154) (dec_true fact155) (dec_true fact157) (dec_true fact159) (dec_true fact161) (dec_false fact162) (dec_false fact163) (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_false fact168) (dec_false fact169) (dec_true fact171) (dec_false fact172) (dec_false fact177) (dec_false fact178) (dec_true fact180) (dec_false fact181) (dec_false fact182) (dec_false fact187)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact189, realises179⟩
-- 00000000000101000000100: sum(long-ray, product(real-scott, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness227 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises227 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  Core.mk_realises 1058816 (dec_false fact190) (dec_false fact191) (dec_false fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_false fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_false fact209) (dec_true fact210) (dec_false fact211) (dec_false fact212)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow227 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058816 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact213, realises227⟩
-- 10000000000101000000100: sum(long-ray, product(telophase, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness228 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))))) := ⟨fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises228 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  Core.mk_realises 1058817 (dec_true fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_false fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow228 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058817 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatUpperSpace))), inferInstance, fact237, realises228⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact238, fact239, fact240, fact241, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_false fact249) (dec_true fact250) (dec_false fact251) (dec_true fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_false fact260) (dec_false fact261)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact262, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_true fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_false fact271) (dec_false fact272) (dec_false fact273) (dec_true fact274) (dec_false fact275) (dec_true fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_false fact285)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact286, realises231⟩
-- 00000000000111000000100: open-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact287, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact287) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_false fact295) (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_true fact301) (dec_true fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_false fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_false fact311)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact312, realises235⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact313, fact314, fact315, fact316, fact317, fact318, fact319, fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_false fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_true fact326) (dec_false fact327) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_false fact335)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact336, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact337, fact338, fact339, fact340, fact341, fact342, fact343, fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_false fact340) (dec_true fact341) (dec_false fact342) (dec_false fact343) (dec_false fact344) (dec_false fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_true fact350) (dec_false fact351) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_true fact357) (dec_false fact358) (dec_false fact359)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact360, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact361) (dec_false fact362) (dec_false fact363) (dec_false fact364) (dec_true fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_false fact371) (dec_true fact372) (dec_false fact373) (dec_true fact374) (dec_false fact375) (dec_true fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_false fact380) (dec_true fact381) (dec_false fact382) (dec_false fact383)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact384, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact385) (dec_true fact386) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_true fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_true fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_false fact406) (dec_false fact407)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact408, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact409, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact409) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_true fact421) (dec_true fact422) (dec_true fact423) (dec_false fact424) (dec_true fact425) (dec_false fact426) (dec_false fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact433, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact434, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454, fact455, fact456, fact457⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact434) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_true fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true fact446) (dec_true fact447) (dec_true fact448) (dec_false fact449) (dec_true fact450) (dec_false fact451) (dec_false fact452) (dec_false fact453) (dec_false fact454) (dec_true fact455) (dec_false fact456) (dec_false fact457)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact458, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact30, fact34, fact36, fact38, fact40, fact42, fact44, fact459, fact460, fact461, fact462, fact70, fact72, fact74, fact463, fact77, fact464, fact465, fact466, fact467, fact469, fact471, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact30) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact459) (dec_false fact460) (dec_false fact461) (dec_false fact462) (dec_true fact70) (dec_false fact72) (dec_true fact74) (dec_false fact463) (dec_false fact77) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_true fact469) (dec_true fact471) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact105, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact472, fact473, fact474, fact475, fact476, fact477, fact478, fact479, fact480, fact481, fact482, fact483, fact484, fact485, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact476) (dec_false fact477) (dec_false fact478) (dec_false fact479) (dec_false fact480) (dec_false fact481) (dec_false fact482) (dec_true fact483) (dec_false fact484) (dec_true fact485) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_true fact492) (dec_true fact493) (dec_false fact494)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact495, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact496, fact497, fact498, fact499, fact501, fact503, fact505, fact506, fact508, fact510, fact512, fact514, fact516, fact518, fact520, fact522, fact524, fact525, fact526, fact528, fact530, fact532, fact534⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact501) (dec_false fact503) (dec_false fact505) (dec_false fact506) (dec_false fact508) (dec_false fact510) (dec_false fact512) (dec_true fact514) (dec_false fact516) (dec_true fact518) (dec_true fact520) (dec_false fact522) (dec_false fact524) (dec_false fact525) (dec_false fact526) (dec_false fact528) (dec_true fact530) (dec_true fact532) (dec_false fact534)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact536, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact537, fact538, fact539, fact540, fact500, fact502, fact504, fact541, fact507, fact509, fact511, fact513, fact515, fact517, fact519, fact521, fact523, fact542, fact543, fact527, fact529, fact531, fact533⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact537) (dec_false fact538) (dec_false fact539) (dec_false fact540) (dec_false fact500) (dec_false fact502) (dec_false fact504) (dec_false fact541) (dec_false fact507) (dec_false fact509) (dec_false fact511) (dec_true fact513) (dec_false fact515) (dec_true fact517) (dec_true fact519) (dec_false fact521) (dec_false fact523) (dec_false fact542) (dec_false fact543) (dec_false fact527) (dec_true fact529) (dec_true fact531) (dec_false fact533)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact535, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact544, fact545, fact546, fact547, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact557, fact561, fact563, fact565, fact567, fact569, fact570, fact571, fact573, fact575, fact577, fact578⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_true fact549) (dec_false fact550) (dec_false fact551) (dec_false fact552) (dec_false fact553) (dec_false fact554) (dec_false fact555) (dec_true fact557) (dec_false fact561) (dec_true fact563) (dec_true fact565) (dec_false fact567) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact573) (dec_true fact575) (dec_true fact577) (dec_false fact578)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact580, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact581, fact582, fact583, fact584, fact585, fact586, fact587, fact588, fact589, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact581) (dec_false fact582) (dec_false fact583) (dec_false fact584) (dec_true fact585) (dec_false fact586) (dec_false fact587) (dec_false fact588) (dec_false fact589) (dec_false fact590) (dec_false fact591) (dec_true fact592) (dec_false fact593) (dec_true fact594) (dec_true fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_true fact602) (dec_false fact603)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact604, realises358⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact150, fact149, fact153, fact148, fact156, fact158, fact160, fact608, fact609, fact613, fact612, fact614, fact617, fact611, fact618, fact170, fact619, fact176, fact621, fact179, fact615, fact622, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact150) (dec_true fact149) (dec_true fact153) (dec_true fact148) (dec_true fact156) (dec_true fact158) (dec_true fact160) (dec_false fact608) (dec_false fact609) (dec_false fact613) (dec_false fact612) (dec_false fact614) (dec_false fact617) (dec_false fact611) (dec_false fact618) (dec_true fact170) (dec_false fact619) (dec_false fact176) (dec_false fact621) (dec_true fact179) (dec_true fact615) (dec_true fact622) (dec_false fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact188, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact623, fact624, fact625, fact626, fact628, fact630, fact632, fact633, fact635, fact637, fact639, fact641, fact643, fact645, fact647, fact649, fact651, fact652, fact653, fact655, fact657, fact659, fact661⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact628) (dec_false fact630) (dec_false fact632) (dec_false fact633) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_true fact641) (dec_false fact643) (dec_true fact645) (dec_true fact647) (dec_true fact649) (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_true fact655) (dec_true fact657) (dec_true fact659) (dec_false fact661)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact663, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact664, fact665, fact666, fact667, fact627, fact629, fact631, fact668, fact634, fact636, fact638, fact640, fact642, fact644, fact646, fact648, fact650, fact669, fact670, fact654, fact656, fact658, fact660⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact664) (dec_false fact665) (dec_false fact666) (dec_false fact667) (dec_false fact627) (dec_false fact629) (dec_false fact631) (dec_false fact668) (dec_false fact634) (dec_false fact636) (dec_false fact638) (dec_true fact640) (dec_false fact642) (dec_true fact644) (dec_true fact646) (dec_true fact648) (dec_false fact650) (dec_false fact669) (dec_false fact670) (dec_true fact654) (dec_true fact656) (dec_true fact658) (dec_false fact660)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact662, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_false fact676) (dec_false fact677) (dec_false fact678) (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_true fact682) (dec_false fact683) (dec_true fact684) (dec_true fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_true fact691) (dec_true fact692) (dec_false fact693)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact694, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_false fact700) (dec_false fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_true fact706) (dec_false fact707) (dec_true fact708) (dec_true fact709) (dec_true fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_true fact715) (dec_true fact716) (dec_false fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact718, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact729, fact731, fact732, fact733, fact734, fact735, fact737, fact738, fact739, fact740, fact742, fact743, fact744, fact745⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_false fact726) (dec_true fact727) (dec_true fact729) (dec_true fact731) (dec_true fact732) (dec_false fact733) (dec_true fact734) (dec_true fact735) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_true fact742) (dec_true fact743) (dec_true fact744) (dec_false fact745)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact746, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact747, Shared01.fact1142, Shared01.fact1119, Shared01.fact1147, Shared01.fact1108, Shared01.fact1148, Shared01.fact1134, fact748, Shared01.fact1127, fact728, fact730, Shared01.fact1107, Shared01.fact1100, Shared01.fact1120, Shared01.fact1104, fact736, Shared01.fact1122, Shared01.fact1149, Shared01.fact1110, fact741, Shared01.fact1113, Shared01.fact1131, Shared01.fact1096⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact747) (dec_false Shared01.fact1142) (dec_false Shared01.fact1119) (dec_false Shared01.fact1147) (dec_false Shared01.fact1108) (dec_false Shared01.fact1148) (dec_false Shared01.fact1134) (dec_true fact748) (dec_true Shared01.fact1127) (dec_true fact728) (dec_true fact730) (dec_true Shared01.fact1107) (dec_false Shared01.fact1100) (dec_true Shared01.fact1120) (dec_true Shared01.fact1104) (dec_true fact736) (dec_false Shared01.fact1122) (dec_false Shared01.fact1149) (dec_false Shared01.fact1110) (dec_true fact741) (dec_true Shared01.fact1113) (dec_true Shared01.fact1131) (dec_false Shared01.fact1096)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1137, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact749, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact749) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_false fact755) (dec_false fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_true fact764) (dec_true fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_false fact772)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact773, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact774, fact776, fact777, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact774) (dec_false fact776) (dec_false fact777) (dec_false fact778) (dec_true fact779) (dec_false fact780) (dec_false fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_true fact786) (dec_true fact787) (dec_true fact788) (dec_true fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_false fact797)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact798, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact799, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact799) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_false fact805) (dec_false fact806) (dec_false fact807) (dec_false fact808) (dec_true fact809) (dec_true fact810) (dec_true fact811) (dec_true fact812) (dec_true fact813) (dec_true fact814) (dec_true fact815) (dec_true fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_true fact821) (dec_true fact822) (dec_false fact823)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact824, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact825, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact825) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_true fact833) (dec_true fact834) (dec_true fact835) (dec_true fact836) (dec_true fact837) (dec_true fact838) (dec_true fact839) (dec_true fact840) (dec_true fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_true fact845) (dec_true fact846) (dec_true fact847) (dec_false fact848)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact849, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact850, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact850) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_false fact862) (dec_true fact863) (dec_false fact864) (dec_true fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact875, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact876, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact876) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_false fact886) (dec_false fact887) (dec_false fact888) (dec_true fact889) (dec_false fact890) (dec_true fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_true fact900)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact901, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact902, fact903, fact904, fact905, fact906, fact908, fact907, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_true fact906) (dec_true fact908) (dec_true fact907) (dec_false fact909) (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_true fact913) (dec_false fact914) (dec_true fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_true fact924)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact925, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact926, fact928, fact929, fact930, fact932, fact935, fact934, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact954⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact926) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_true fact932) (dec_true fact935) (dec_true fact934) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_false fact939) (dec_true fact940) (dec_true fact941) (dec_true fact942) (dec_false fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact954)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact955, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact956, fact957, fact958, fact959, fact960, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact956) (dec_false fact957) (dec_false fact958) (dec_false fact959) (dec_true fact960) (dec_true fact962) (dec_true fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968) (dec_true fact969) (dec_true fact970) (dec_false fact971) (dec_true fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_true fact980)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact981, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact29, fact28, fact52, fact982, fact931, fact961, fact933, fact47, fact49, fact60, fact62, fact69, fact66, fact68, fact59, fact972, fact82, fact58, fact86, fact91, fact96, fact99, fact953⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true fact29) (dec_true fact28) (dec_true fact52) (dec_true fact982) (dec_true fact931) (dec_true fact961) (dec_true fact933) (dec_false fact47) (dec_false fact49) (dec_false fact60) (dec_false fact62) (dec_true fact69) (dec_true fact66) (dec_true fact68) (dec_false fact59) (dec_true fact972) (dec_false fact82) (dec_false fact58) (dec_false fact86) (dec_false fact91) (dec_false fact96) (dec_false fact99) (dec_true fact953)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact104, realises629⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_true fact994) (dec_false fact995) (dec_true fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_false fact1002) (dec_true fact1003) (dec_false fact1004) (dec_true fact1005)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1006, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1007, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact1007) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_true fact1012) (dec_false fact1013) (dec_false fact1014) (dec_false fact1015) (dec_false fact1016) (dec_false fact1017) (dec_false fact1018) (dec_true fact1019) (dec_false fact1020) (dec_true fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_true fact1028) (dec_false fact1029) (dec_true fact1030)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1031, realises759⟩
-- 00001110000101000000101: sum(long-ray, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness760 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1032, fact1033, fact1034, fact1035, fact1036, fact1038, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1059⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises760 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  Core.mk_realises 5253232 (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_true fact1038) (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_true fact1045) (dec_false fact1046) (dec_true fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_true fact1054) (dec_false fact1055) (dec_true fact1059)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow760 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253232 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1060, realises760⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1061, fact1062, fact1063, fact1064, fact1065, fact1067, fact1066, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_true fact1065) (dec_true fact1067) (dec_true fact1066) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_true fact1072) (dec_false fact1073) (dec_true fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_true fact1081) (dec_false fact1082) (dec_true fact1083)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1084, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1085, fact1087, fact1089, fact1093, fact1086, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1088, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1085) (dec_false fact1087) (dec_false fact1089) (dec_false fact1093) (dec_false fact1086) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_true fact1100) (dec_true fact1101) (dec_true fact1102) (dec_false fact1103) (dec_false fact1088) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_true fact1108) (dec_false fact1109) (dec_true fact1110)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1111, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_false fact1122) (dec_true fact1123) (dec_false fact1124) (dec_true fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_false fact1129) (dec_false fact1130) (dec_false fact1131) (dec_true fact1132) (dec_false fact1133) (dec_true fact1134)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1135, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1136, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1136) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141) (dec_false fact1142) (dec_false fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_true fact1148) (dec_false fact1149) (dec_true fact1150) (dec_false fact1151) (dec_true fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_false fact1158) (dec_true fact1159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1160, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_true fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_true fact1172) (dec_false fact1173) (dec_true fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_true fact1181) (dec_false fact1182) (dec_true fact1183)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1184, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1185) (dec_false fact1186) (dec_false fact1187) (dec_false fact1188) (dec_true fact1189) (dec_true fact1190) (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_true fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_true fact1205) (dec_false fact1206) (dec_true fact1207)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1208, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1209) (dec_false fact1210) (dec_false fact1211) (dec_false fact1212) (dec_true fact1213) (dec_true fact1214) (dec_true fact1215) (dec_false fact1216) (dec_false fact1217) (dec_false fact1218) (dec_false fact1219) (dec_true fact1220) (dec_false fact1221) (dec_true fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_true fact1229) (dec_false fact1230) (dec_true fact1231)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1232, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared01.fact405, Shared02.fact1093, Shared02.fact1058, Shared02.fact1057, fact242, fact1037, fact1039, Shared01.fact397, Shared01.fact419, Shared01.fact404, Shared01.fact406, Shared02.fact1069, Shared01.fact408, Shared02.fact1068, Shared01.fact403, Shared02.fact1059, Shared01.fact418, Shared01.fact402, Shared01.fact416, Shared01.fact415, Shared02.fact1077, Shared02.fact1087, fact1058⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared01.fact405) (dec_true Shared02.fact1093) (dec_true Shared02.fact1058) (dec_true Shared02.fact1057) (dec_true fact242) (dec_true fact1037) (dec_true fact1039) (dec_false Shared01.fact397) (dec_false Shared01.fact419) (dec_false Shared01.fact404) (dec_false Shared01.fact406) (dec_true Shared02.fact1069) (dec_false Shared01.fact408) (dec_true Shared02.fact1068) (dec_false Shared01.fact403) (dec_true Shared02.fact1059) (dec_false Shared01.fact418) (dec_false Shared01.fact402) (dec_false Shared01.fact416) (dec_false Shared01.fact415) (dec_true Shared02.fact1077) (dec_false Shared02.fact1087) (dec_true fact1058)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared02.fact1094, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1233, fact1234, fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1233) (dec_false fact1234) (dec_false fact1235) (dec_false fact1236) (dec_true fact1237) (dec_true fact1238) (dec_true fact1239) (dec_false fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_true fact1244) (dec_true fact1245) (dec_true fact1246) (dec_false fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_true fact1253) (dec_false fact1254) (dec_true fact1255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1256, realises842⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_true fact1262) (dec_true fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_false fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_true fact1277) (dec_true fact1278) (dec_true fact1279)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1280, realises892⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1281, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1281) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_true fact1305) (dec_true fact1306)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1307, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1308, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1308) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_true fact1320) (dec_false fact1321) (dec_true fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_true fact1330) (dec_true fact1331)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1332, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1333, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1333) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_true fact1345) (dec_false fact1346) (dec_true fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_true fact1354) (dec_true fact1355) (dec_true fact1356)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1357, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1358, fact1359, fact1360, fact1361, fact1362, fact1364, fact1363, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_true fact1364) (dec_true fact1363) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_false fact1368) (dec_true fact1369) (dec_false fact1370) (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_true fact1378) (dec_true fact1379) (dec_true fact1380)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1381, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_false fact1392) (dec_true fact1393) (dec_false fact1394) (dec_true fact1395) (dec_false fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_true fact1402) (dec_true fact1403) (dec_true fact1404)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1405, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared02.fact292, Shared02.fact291, Shared02.fact307, Shared02.fact311, Shared02.fact304, fact5, Shared02.fact309, Shared02.fact288, Shared02.fact308, Shared02.fact287, Shared02.fact293, Shared02.fact301, Shared02.fact297, Shared02.fact300, Shared02.fact286, Shared02.fact294, Shared02.fact305, Shared02.fact312, Shared02.fact306, Shared02.fact303, fact468, fact470, Shared02.fact290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared02.fact292) (dec_true Shared02.fact291) (dec_false Shared02.fact307) (dec_false Shared02.fact311) (dec_true Shared02.fact304) (dec_true fact5) (dec_true Shared02.fact309) (dec_false Shared02.fact288) (dec_false Shared02.fact308) (dec_false Shared02.fact287) (dec_false Shared02.fact293) (dec_true Shared02.fact301) (dec_false Shared02.fact297) (dec_true Shared02.fact300) (dec_false Shared02.fact286) (dec_false Shared02.fact294) (dec_false Shared02.fact305) (dec_false Shared02.fact312) (dec_false Shared02.fact306) (dec_false Shared02.fact303) (dec_true fact468) (dec_true fact470) (dec_true Shared02.fact290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared02.fact310, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1406, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1406) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_false fact1417) (dec_false fact1418) (dec_false fact1419) (dec_true fact1420) (dec_false fact1421) (dec_true fact1422) (dec_true fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_true fact1430) (dec_true fact1431)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1432, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1433, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452, fact1453, fact1454, fact1455, fact1456⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1433) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_false fact1439) (dec_false fact1440) (dec_false fact1441) (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_true fact1445) (dec_false fact1446) (dec_true fact1447) (dec_true fact1448) (dec_false fact1449) (dec_false fact1450) (dec_false fact1451) (dec_false fact1452) (dec_false fact1453) (dec_true fact1454) (dec_true fact1455) (dec_true fact1456)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1457, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1458, fact1459, fact1460, fact1461, fact1462, fact1465, fact1466, fact1467, fact1469, fact1471, fact1473, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1486⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_true fact1462) (dec_true fact1465) (dec_true fact1466) (dec_false fact1467) (dec_false fact1469) (dec_false fact1471) (dec_false fact1473) (dec_true fact1474) (dec_false fact1475) (dec_true fact1476) (dec_true fact1477) (dec_false fact1478) (dec_false fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_true fact1483) (dec_true fact1484) (dec_true fact1486)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1487, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1488, fact1489, fact1490, fact1491, fact548, fact1464, fact1463, fact1492, fact1468, fact1470, fact1472, fact556, fact560, fact562, fact564, fact566, fact568, fact1493, fact1494, fact572, fact574, fact576, fact1485⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_true fact548) (dec_true fact1464) (dec_true fact1463) (dec_false fact1492) (dec_false fact1468) (dec_false fact1470) (dec_false fact1472) (dec_true fact556) (dec_false fact560) (dec_true fact562) (dec_true fact564) (dec_false fact566) (dec_false fact568) (dec_false fact1493) (dec_false fact1494) (dec_false fact572) (dec_true fact574) (dec_true fact576) (dec_true fact1485)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact579, realises932⟩
-- 10001110000010010001111: open-extension(metric-fan)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1070 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.MetricFan))) := ⟨fact1495, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1070 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.MetricFan)) = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  Core.mk_realises 7901297 (dec_true fact1495) (dec_false fact1497) (dec_false fact1498) (dec_false fact1499) (dec_true fact1500) (dec_true fact1501) (dec_true fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_true fact1508) (dec_false fact1509) (dec_false fact1510) (dec_true fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_true fact1515) (dec_true fact1516) (dec_true fact1517) (dec_true fact1518)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1070 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7901297 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.MetricFan)), inferInstance, fact1519, realises1070⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1520, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1520) (dec_false fact1522) (dec_false fact1523) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_true fact1532) (dec_false fact1533) (dec_true fact1534) (dec_true fact1535) (dec_true fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_true fact1541) (dec_true fact1542) (dec_true fact1543)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1544, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1545, fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1545) (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_false fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_false fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_false fact1562) (dec_false fact1563) (dec_false fact1564) (dec_true fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1569, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1570, fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1570) (dec_false fact1571) (dec_false fact1572) (dec_false fact1573) (dec_true fact1574) (dec_false fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_true fact1581) (dec_false fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585) (dec_false fact1586) (dec_false fact1587) (dec_false fact1588) (dec_true fact1589) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1593, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1602, fact1603, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1594) (dec_false fact1595) (dec_false fact1596) (dec_false fact1597) (dec_true fact1598) (dec_false fact1599) (dec_false fact1600) (dec_false fact1601) (dec_false fact1602) (dec_false fact1603) (dec_false fact1604) (dec_true fact1605) (dec_false fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_true fact1613) (dec_true fact1614) (dec_true fact1615) (dec_true fact1616)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1617, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared01.fact1166, Shared01.fact1168, Shared01.fact1162, Shared01.fact1169, fact1618, fact1619, fact1620, Shared01.fact1150, fact1621, Shared01.fact1151, Shared01.fact1152, Shared01.fact1158, Shared01.fact1156, Shared01.fact1163, Shared01.fact1157, Shared01.fact1155, Shared01.fact1164, Shared01.fact1170, Shared01.fact1160, Shared01.fact1159, Shared01.fact1161, Shared01.fact1165, fact1622⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared01.fact1166) (dec_false Shared01.fact1168) (dec_false Shared01.fact1162) (dec_false Shared01.fact1169) (dec_true fact1618) (dec_true fact1619) (dec_true fact1620) (dec_false Shared01.fact1150) (dec_true fact1621) (dec_true Shared01.fact1151) (dec_true Shared01.fact1152) (dec_true Shared01.fact1158) (dec_false Shared01.fact1156) (dec_true Shared01.fact1163) (dec_true Shared01.fact1157) (dec_true Shared01.fact1155) (dec_false Shared01.fact1164) (dec_false Shared01.fact1170) (dec_false Shared01.fact1160) (dec_true Shared01.fact1159) (dec_true Shared01.fact1161) (dec_true Shared01.fact1165) (dec_true fact1622)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared01.fact1167, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact278, Shared03.fact280, Shared03.fact270, Shared03.fact281, Shared03.fact264, Shared03.fact282, Shared03.fact276, Shared03.fact149, Shared03.fact274, Shared03.fact257, Shared03.fact260, Shared03.fact151, Shared03.fact140, Shared03.fact150, Shared03.fact262, Shared03.fact261, Shared03.fact192, Shared03.fact269, Shared03.fact265, Shared03.fact164, Shared03.fact266, Shared03.fact275, Shared03.fact258⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact278) (dec_false Shared03.fact280) (dec_false Shared03.fact270) (dec_false Shared03.fact281) (dec_true Shared03.fact264) (dec_true Shared03.fact282) (dec_true Shared03.fact276) (dec_true Shared03.fact149) (dec_true Shared03.fact274) (dec_true Shared03.fact257) (dec_true Shared03.fact260) (dec_true Shared03.fact151) (dec_false Shared03.fact140) (dec_true Shared03.fact150) (dec_true Shared03.fact262) (dec_true Shared03.fact261) (dec_false Shared03.fact192) (dec_false Shared03.fact269) (dec_false Shared03.fact265) (dec_true Shared03.fact164) (dec_true Shared03.fact266) (dec_true Shared03.fact275) (dec_true Shared03.fact258)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact212, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1623, fact1624, fact1626, fact1630, fact1631, fact1625, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1641, fact1642, fact1645, fact1646, fact1647, fact1648, fact1649, fact1650⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1623) (dec_false fact1624) (dec_false fact1626) (dec_false fact1630) (dec_true fact1631) (dec_false fact1625) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_false fact1635) (dec_false fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639) (dec_true fact1640) (dec_true fact1641) (dec_false fact1642) (dec_false fact1645) (dec_false fact1646) (dec_true fact1647) (dec_true fact1648) (dec_true fact1649) (dec_true fact1650)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1651, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1652, fact1664, fact1666, fact1669, fact1670, fact1665, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1652) (dec_false fact1664) (dec_false fact1666) (dec_false fact1669) (dec_true fact1670) (dec_false fact1665) (dec_false fact1671) (dec_false fact1672) (dec_false fact1673) (dec_false fact1674) (dec_false fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1680) (dec_false fact1681) (dec_false fact1683) (dec_false fact1684) (dec_true fact1685) (dec_true fact1686) (dec_true fact1687) (dec_true fact1688)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1689, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1690, fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1690) (dec_false fact1692) (dec_false fact1693) (dec_false fact1694) (dec_true fact1695) (dec_true fact1696) (dec_true fact1697) (dec_false fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_false fact1707) (dec_false fact1708) (dec_false fact1709) (dec_true fact1710) (dec_true fact1711) (dec_true fact1712) (dec_true fact1713)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1714, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1715, fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1715) (dec_false fact1716) (dec_false fact1717) (dec_false fact1718) (dec_true fact1719) (dec_true fact1720) (dec_true fact1721) (dec_true fact1722) (dec_true fact1723) (dec_true fact1724) (dec_true fact1725) (dec_true fact1726) (dec_true fact1727) (dec_true fact1728) (dec_true fact1729) (dec_true fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_true fact1734) (dec_true fact1735) (dec_true fact1736) (dec_true fact1737)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1738, realises1098⟩
-- 11111110000000010101111: metric-fan
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1111 : (TopologyByExample.TDSpace TopologyByExample.MetricFan) ∧ (T1Space TopologyByExample.MetricFan) ∧ (TopologyByExample.KCSpace TopologyByExample.MetricFan) ∧ (T2Space TopologyByExample.MetricFan) ∧ (TopologyByExample.DSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.MetricFan) ∧ (TopologyByExample.SoberSpace TopologyByExample.MetricFan) ∧ (¬(AlexandrovDiscrete TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.MetricFan)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.MetricFan)) ∧ (¬(CompactSpace TopologyByExample.MetricFan)) ∧ (¬(LocallyCompactSpace TopologyByExample.MetricFan)) ∧ (¬(PrespectralSpace TopologyByExample.MetricFan)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.MetricFan) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.MetricFan)) ∧ (ZeroDimensionalSpace TopologyByExample.MetricFan) ∧ (¬(Finite TopologyByExample.MetricFan)) ∧ (Countable TopologyByExample.MetricFan) ∧ (FirstCountableTopology TopologyByExample.MetricFan) ∧ (SecondCountableTopology TopologyByExample.MetricFan) ∧ (BaireSpace TopologyByExample.MetricFan) := ⟨Shared03.fact305, Shared03.fact300, Shared03.fact292, Shared03.fact291, Shared03.fact301, Shared03.fact309, Shared03.fact297, Shared03.fact284, Shared03.fact306, Shared03.fact287, Shared03.fact286, Shared03.fact298, Shared03.fact295, Shared03.fact283, Shared03.fact296, Shared03.fact293, Shared03.fact304, fact1739, Shared03.fact302, Shared03.fact299, Shared03.fact303, Shared03.fact307, Shared03.fact289⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1111 : Core.studyRow (TopologyByExample.MetricFan) = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  Core.mk_realises 8028287 (dec_true Shared03.fact305) (dec_true Shared03.fact300) (dec_true Shared03.fact292) (dec_true Shared03.fact291) (dec_true Shared03.fact301) (dec_true Shared03.fact309) (dec_true Shared03.fact297) (dec_false Shared03.fact284) (dec_false Shared03.fact306) (dec_false Shared03.fact287) (dec_false Shared03.fact286) (dec_false Shared03.fact298) (dec_false Shared03.fact295) (dec_false Shared03.fact283) (dec_false Shared03.fact296) (dec_true Shared03.fact293) (dec_false Shared03.fact304) (dec_true fact1739) (dec_false Shared03.fact302) (dec_true Shared03.fact299) (dec_true Shared03.fact303) (dec_true Shared03.fact307) (dec_true Shared03.fact289)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1111 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (8028287 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.MetricFan), inferInstance, Shared03.fact308, realises1111⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
