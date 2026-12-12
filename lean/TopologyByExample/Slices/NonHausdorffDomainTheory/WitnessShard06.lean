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
private noncomputable abbrev sp25 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp26 := (TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp27 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp28 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp29 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))
private noncomputable abbrev sp30 := (TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp31 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp32 := (TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp33 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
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
private noncomputable abbrev sp57 := (TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp58 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp59 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp60 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp61 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp63 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp65 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp66 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp68 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp12) :=
  propLogic56 _ _ _ Shared01.fact243 Shared02.fact459 («conditional_rule.sum-t-d» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp12)) :=
  propLogic20 _ _ _ Shared02.fact462 («conditional_rule.sum-t1» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact258 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp12)) :=
  propLogic13 _ _ _ Shared01.fact262 («conditional_rule.sum-t2» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp12) :=
  propLogic56 _ _ _ Shared01.fact255 Shared02.fact446 («conditional_rule.sum-d-space» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic4 _ _ Shared01.fact260 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp68)))
private theorem fact6 : TopologyByExample.WellFilteredSpace (sp12) :=
  propLogic56 _ _ _ fact5 Shared02.fact463 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact457 («conditional_rule.sum-sober» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic13 _ _ _ Shared01.fact239 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact259 («conditional_rule.sum-scott» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact238 («conditional_rule.sum-b-space» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact244 («conditional_rule.sum-c-space» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(TopologyByExample.CoreCompactSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact443 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(CompactSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact248 («conditional_rule.sum-compact» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(LocallyCompactSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact451 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(PrespectralSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact237 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact245 («conditional_rule.sum-coherent» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact256 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(ZeroDimensionalSpace (sp12)) :=
  propLogic13 _ _ _ Shared01.fact263 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Finite (sp12)) :=
  propLogic13 _ _ _ Shared01.fact257 («conditional_rule.sum-finite» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(Countable (sp12)) :=
  propLogic13 _ _ _ Shared01.fact254 («conditional_rule.sum-countable» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(FirstCountableTopology (sp12)) :=
  propLogic20 _ _ _ Shared02.fact450 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(SecondCountableTopology (sp12)) :=
  propLogic20 _ _ _ Shared02.fact455 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : ¬(BaireSpace (sp12)) :=
  propLogic20 _ _ _ Shared02.fact432 («conditional_rule.sum-baire» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact24 : T0Space (sp12) :=
  propLogic56 _ _ _ Shared01.fact261 Shared02.fact461 («conditional_rule.sum-t0» (X := (sp68)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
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
  propLogic3 _ _ fact26 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact28 : T1Space (sp67) :=
  propLogic67 _ _ fact27 («conditional_rule.one-point-compactification-t1» (X := (TopologyByExample.OpenLongRay)))
private theorem fact29 : TopologyByExample.TDSpace (sp67) :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp67)))
private theorem fact30 : TopologyByExample.TDSpace (sp51) :=
  propLogic17 _ _ _ Shared01.fact243 Shared03.fact791 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : TopologyByExample.TDSpace (sp23) :=
  propLogic39 _ _ _ fact29 fact30 («conditional_rule.sum-t-d» (X := (sp67)) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition32 : Nonempty (sp68) := by
  have h66 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h66
  have h67 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h66
    exact (inferInstance))
  let : Nonempty Bool := h67
  have h65 : Nonempty (sp68) := (by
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
private theorem fact34 : ¬(T1Space (sp51)) :=
  have _h68 : Nonempty (sp68) := condition32
  have _h70 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic20 _ _ _ Shared03.fact716 («conditional_rule.product-t1» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact35 : ¬(T1Space (sp23)) :=
  propLogic38 _ _ _ fact34 («conditional_rule.sum-t1» (X := (sp67)) (Y := (sp51)))
private theorem fact36 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h75 : Nonempty (sp68) := condition32
  have _h76 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic45 _ _ _ Shared01.fact258 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact37 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic38 _ _ _ fact36 («conditional_rule.sum-kc-space» (X := (sp67)) (Y := (sp51)))
private theorem fact38 : ¬(T2Space (sp51)) :=
  have _h81 : Nonempty (sp68) := condition32
  have _h82 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared01.fact262 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact39 : ¬(T2Space (sp23)) :=
  propLogic38 _ _ _ fact38 («conditional_rule.sum-t2» (X := (sp67)) (Y := (sp51)))
private theorem fact40 : ¬(TopologyByExample.DSpace (sp51)) :=
  have _h87 : Nonempty (sp68) := condition32
  have _h88 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic20 _ _ _ Shared03.fact215 («conditional_rule.product-d-space» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact41 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic38 _ _ _ fact40 («conditional_rule.sum-d-space» (X := (sp67)) (Y := (sp51)))
private theorem fact42 : ¬(TopologyByExample.WellFilteredSpace (sp51)) :=
  have _h93 : Nonempty (sp68) := condition32
  have _h94 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic71 _ _ _ _ _ Shared03.fact709 («conditional_rule.product-well-filtered-transfers» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact43 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic38 _ _ _ fact42 («conditional_rule.sum-well-filtered» (X := (sp67)) (Y := (sp51)))
private theorem fact44 : ¬(TopologyByExample.SoberSpace (sp51)) :=
  have _h99 : Nonempty (sp68) := condition32
  have _h100 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic20 _ _ _ Shared03.fact710 («conditional_rule.product-sober» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact45 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic38 _ _ _ fact44 («conditional_rule.sum-sober» (X := (sp67)) (Y := (sp51)))
private theorem fact46 : ¬(LocallyPathConnectedSpace (sp67)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact47 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic0 _ _ fact46 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp67)))
private theorem fact48 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic40 _ _ _ fact47 («conditional_rule.sum-alexandrov» (X := (sp67)) (Y := (sp51)))
private theorem fact49 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic10 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp67)))
private theorem fact50 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic40 _ _ _ fact49 («conditional_rule.sum-scott» (X := (sp67)) (Y := (sp51)))
private theorem fact51 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact52 : TopologyByExample.KCSpace (sp67) :=
  propLogic108 _ _ _ _ _ _ _ _ _ _ fact26 fact51 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact53 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact54 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact53 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact56 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact57 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic42 _ _ _ fact54 fact56 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact58 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic21 _ _ fact57 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact59 : ¬(PrespectralSpace (sp67)) :=
  propLogic2 _ _ _ fact52 fact58 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp67)))
private theorem fact60 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic0 _ _ fact59 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp67)))
private theorem fact61 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic40 _ _ _ fact60 («conditional_rule.sum-b-space» (X := (sp67)) (Y := (sp51)))
private theorem fact62 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic10 _ _ _ fact29 fact47 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp67)))
private theorem fact63 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic40 _ _ _ fact62 («conditional_rule.sum-c-space» (X := (sp67)) (Y := (sp51)))
private theorem fact64 : WeaklyLocallyCompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instWeaklyLocallyCompactSpace
private theorem fact65 : RegularSpace (sp67) :=
  propLogic101 _ _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-regular-iff» (X := (TopologyByExample.OpenLongRay)))
private theorem fact66 : CompactSpace (sp67) :=
  propLogic16 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact67 : WeaklyLocallyCompactSpace (sp67) :=
  propLogic4 _ _ fact66 (fun _ ↦ «conditional_rule.compact-implies-weakly-locally-compact» (X := (sp67)))
private theorem fact68 : LocallyCompactSpace (sp67) :=
  propLogic17 _ _ _ fact65 fact67 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-locally-compact» (X := (sp67)))
private theorem fact69 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic3 _ _ fact68 (fun _ ↦ «conditional_rule.locally-compact-implies-core-compact» (X := (sp67)))
private theorem fact70 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic17 _ _ _ Shared01.fact252 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact71 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic39 _ _ _ fact69 fact70 («conditional_rule.sum-core-compact» (X := (sp67)) (Y := (sp51)))
private theorem fact72 : ¬(CompactSpace (sp51)) :=
  have _h147 : Nonempty (sp68) := condition32
  have _h148 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared01.fact248 («conditional_rule.product-compact» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact73 : ¬(CompactSpace (sp23)) :=
  propLogic38 _ _ _ fact72 («conditional_rule.sum-compact» (X := (sp67)) (Y := (sp51)))
private theorem fact74 : LocallyCompactSpace (sp51) :=
  propLogic17 _ _ _ Shared01.fact251 Shared03.fact204 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact75 : LocallyCompactSpace (sp23) :=
  propLogic39 _ _ _ fact68 fact74 («conditional_rule.sum-locally-compact» (X := (sp67)) (Y := (sp51)))
private theorem fact76 : ¬(PrespectralSpace (sp23)) :=
  propLogic40 _ _ _ fact59 («conditional_rule.sum-compact-open-basis» (X := (sp67)) (Y := (sp51)))
private theorem fact77 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h159 : Nonempty (sp68) := condition32
  have _h160 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic52 _ _ _ _ _ Shared01.fact245 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact78 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic38 _ _ _ fact77 («conditional_rule.sum-coherent» (X := (sp67)) (Y := (sp51)))
private theorem fact79 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact80 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact79 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic21 _ _ fact81 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact83 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic40 _ _ _ fact82 («conditional_rule.sum-noetherian» (X := (sp67)) (Y := (sp51)))
private theorem fact84 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic40 _ _ _ fact58 («conditional_rule.sum-zero-dimensional» (X := (sp67)) (Y := (sp51)))
private theorem fact85 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact80 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact86 : ¬(Finite (sp67)) :=
  propLogic85 _ _ fact85 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact87 : ¬(Finite (sp23)) :=
  propLogic40 _ _ _ fact86 («conditional_rule.sum-finite» (X := (sp67)) (Y := (sp51)))
private theorem fact88 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact89 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact88 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact90 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact91 : ¬(Countable (sp67)) :=
  propLogic85 _ _ fact90 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact92 : ¬(Countable (sp23)) :=
  propLogic40 _ _ _ fact91 («conditional_rule.sum-countable» (X := (sp67)) (Y := (sp51)))
private theorem fact93 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact94 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact95 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic57 _ _ _ fact93 fact94 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact96 : ¬(FirstCountableTopology (sp67)) :=
  propLogic117 _ _ _ fact27 fact95 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact97 : ¬(FirstCountableTopology (sp23)) :=
  propLogic40 _ _ _ fact96 («conditional_rule.sum-first-countable» (X := (sp67)) (Y := (sp51)))
private theorem fact98 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic0 _ _ fact89 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact99 : ¬(SecondCountableTopology (sp67)) :=
  propLogic21 _ _ fact98 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact100 : ¬(SecondCountableTopology (sp23)) :=
  propLogic40 _ _ _ fact99 («conditional_rule.sum-second-countable» (X := (sp67)) (Y := (sp51)))
private theorem fact101 : ¬(BaireSpace (sp51)) :=
  have _h201 : Nonempty (sp68) := condition32
  have _h202 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic44 _ _ _ _ _ _ _ Shared03.fact682 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact102 : ¬(BaireSpace (sp23)) :=
  propLogic38 _ _ _ fact101 («conditional_rule.sum-baire» (X := (sp67)) (Y := (sp51)))
private theorem fact103 : T0Space TopologyByExample.OpenLongRay :=
  propLogic3 _ _ fact27 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact104 : T0Space (sp67) :=
  propLogic67 _ _ fact103 («conditional_rule.one-point-compactification-t0» (X := (TopologyByExample.OpenLongRay)))
private theorem fact105 : T0Space (sp51) :=
  propLogic17 _ _ _ Shared01.fact261 Shared03.fact255 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact106 : T0Space (sp23) :=
  propLogic39 _ _ _ fact104 fact105 («conditional_rule.sum-t0» (X := (sp67)) (Y := (sp51)))
private theorem fact107 : ¬(TopologyByExample.TDSpace (sp20)) :=
  propLogic11 _ _ _ Shared03.fact712 («conditional_rule.sum-t-d» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact108 : ¬(T1Space (sp20)) :=
  propLogic11 _ _ _ Shared03.fact811 («conditional_rule.sum-t1» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition109 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h220 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h220
private theorem fact110 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h219 : Nonempty (sp68) := condition32
  have _h221 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic54 _ _ _ Shared03.fact509 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact111 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic14 _ _ _ fact110 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact112 : ¬(T2Space (sp43)) :=
  have _h226 : Nonempty (sp68) := condition32
  have _h227 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic38 _ _ _ Shared03.fact518 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact113 : ¬(T2Space (sp20)) :=
  propLogic14 _ _ _ fact112 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact114 : TopologyByExample.DSpace (sp43) :=
  propLogic37 _ _ _ Shared01.fact255 Shared03.fact506 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact115 : TopologyByExample.DSpace (sp20) :=
  propLogic18 _ _ _ Shared03.fact734 fact114 («conditional_rule.sum-d-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact116 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  have _h236 : Nonempty (sp68) := condition32
  have _h237 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic79 _ _ _ _ _ Shared03.fact244 («conditional_rule.product-well-filtered-transfers» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact117 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic14 _ _ _ fact116 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact118 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  have _h242 : Nonempty (sp68) := condition32
  have _h243 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic38 _ _ _ Shared03.fact245 («conditional_rule.product-sober» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact119 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic14 _ _ _ fact118 («conditional_rule.sum-sober» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact120 : ¬(AlexandrovDiscrete (sp43)) :=
  have _h248 : Nonempty (sp68) := condition32
  have _h249 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic38 _ _ _ Shared03.fact82 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact121 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic14 _ _ _ fact120 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact122 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  have _h254 : Nonempty (sp68) := condition32
  have _h255 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic79 _ _ _ _ _ Shared03.fact237 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact123 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic14 _ _ _ fact122 («conditional_rule.sum-scott» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact124 : ¬(TopologyByExample.BSpace (sp43)) :=
  have _h260 : Nonempty (sp68) := condition32
  have _h261 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic38 _ _ _ Shared03.fact89 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic14 _ _ _ fact124 («conditional_rule.sum-b-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp43)) :=
  have _h266 : Nonempty (sp68) := condition32
  have _h267 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic38 _ _ _ Shared03.fact88 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact127 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic14 _ _ _ fact126 («conditional_rule.sum-c-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact128 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic37 _ _ _ Shared01.fact252 Shared03.fact115 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact129 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic18 _ _ _ Shared03.fact694 fact128 («conditional_rule.sum-core-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact130 : ¬(CompactSpace (sp43)) :=
  have _h276 : Nonempty (sp68) := condition32
  have _h277 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic40 _ _ _ Shared01.fact248 («conditional_rule.product-compact» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact131 : ¬(CompactSpace (sp20)) :=
  propLogic14 _ _ _ fact130 («conditional_rule.sum-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact132 : LocallyCompactSpace (sp43) :=
  propLogic37 _ _ _ Shared01.fact251 Shared03.fact114 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact133 : LocallyCompactSpace (sp20) :=
  propLogic18 _ _ _ Shared03.fact693 fact132 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact134 : ¬(PrespectralSpace (sp43)) :=
  have _h286 : Nonempty (sp68) := condition32
  have _h287 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic40 _ _ _ Shared01.fact237 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact135 : ¬(PrespectralSpace (sp20)) :=
  propLogic14 _ _ _ fact134 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact136 : ¬(TopologyByExample.CoherentSpace (sp43)) :=
  have _h292 : Nonempty (sp68) := condition32
  have _h293 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic53 _ _ _ _ _ Shared01.fact245 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact137 : ¬(TopologyByExample.CoherentSpace (sp20)) :=
  propLogic14 _ _ _ fact136 («conditional_rule.sum-coherent» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact138 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  have _h298 : Nonempty (sp68) := condition32
  have _h299 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic40 _ _ _ Shared01.fact256 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact139 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic14 _ _ _ fact138 («conditional_rule.sum-noetherian» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact140 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h304 : Nonempty (sp68) := condition32
  have _h305 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic38 _ _ _ Shared03.fact522 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact141 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic14 _ _ _ fact140 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact142 : ¬(Finite (sp43)) :=
  have _h310 : Nonempty (sp68) := condition32
  have _h311 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic38 _ _ _ Shared03.fact219 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact143 : ¬(Finite (sp20)) :=
  propLogic14 _ _ _ fact142 («conditional_rule.sum-finite» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact144 : ¬(Countable (sp43)) :=
  have _h316 : Nonempty (sp68) := condition32
  have _h317 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic40 _ _ _ Shared01.fact254 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact145 : ¬(Countable (sp20)) :=
  propLogic14 _ _ _ fact144 («conditional_rule.sum-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact146 : ¬(FirstCountableTopology (sp43)) :=
  have _h322 : Nonempty (sp68) := condition32
  propLogic21 _ _ Shared03.fact81 («conditional_rule.product-first-countable-second-factor» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact147 : ¬(FirstCountableTopology (sp20)) :=
  propLogic14 _ _ _ fact146 («conditional_rule.sum-first-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact148 : ¬(SecondCountableTopology (sp43)) :=
  have _h327 : Nonempty (sp68) := condition32
  propLogic21 _ _ Shared03.fact153 («conditional_rule.product-second-countable-second-factor» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact149 : ¬(SecondCountableTopology (sp20)) :=
  propLogic14 _ _ _ fact148 («conditional_rule.sum-second-countable» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact150 : ¬(BaireSpace (sp43)) :=
  have _h332 : Nonempty (sp68) := condition32
  have _h333 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition109
  propLogic78 _ _ _ _ _ _ _ Shared03.fact500 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact151 : ¬(BaireSpace (sp20)) :=
  propLogic14 _ _ _ fact150 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact152 : T0Space (sp43) :=
  propLogic37 _ _ _ Shared01.fact261 Shared03.fact166 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact153 : T0Space (sp20) :=
  propLogic18 _ _ _ Shared03.fact714 fact152 («conditional_rule.sum-t0» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact154 : TopologyByExample.TDSpace (sp43) :=
  propLogic37 _ _ _ Shared01.fact243 Shared03.fact513 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact155 : T1Space (sp43) :=
  propLogic37 _ _ _ Shared01.fact242 Shared03.fact165 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp68)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact156 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact157 : T1Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact158 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact159 : TopologyByExample.TDSpace (sp62) :=
  propLogic56 _ _ _ Shared00.fact27 fact158 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact160 : T1Space (sp62) :=
  propLogic56 _ _ _ Shared00.fact23 fact157 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact161 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact162 : TopologyByExample.KCSpace (sp62) :=
  propLogic56 _ _ _ Shared00.fact13 fact161 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact163 : T2Space (sp62) :=
  propLogic56 _ _ _ Shared00.fact12 fact156 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact164 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact165 : TopologyByExample.DSpace (sp62) :=
  propLogic56 _ _ _ Shared00.fact24 fact164 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact166 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic4 _ _ fact161 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact167 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic56 _ _ _ Shared00.fact29 fact166 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact168 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact156 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact169 : TopologyByExample.SoberSpace (sp62) :=
  propLogic56 _ _ _ Shared00.fact21 fact168 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact170 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic13 _ _ _ Shared00.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact171 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact28 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact172 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact173 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact174 : ¬(TopologyByExample.CoreCompactSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact175 : ¬(CompactSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact176 : ¬(LocallyCompactSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact177 : ¬(PrespectralSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact178 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact161 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact179 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic56 _ _ _ Shared00.fact14 fact178 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic13 _ _ _ Shared00.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact181 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact182 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact181 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact183 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact182 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact184 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact183 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact185 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic20 _ _ _ fact184 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact186 : ¬(Finite (sp62)) :=
  propLogic13 _ _ _ Shared00.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact187 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact188 : Countable (sp62) :=
  propLogic56 _ _ _ Shared00.fact3 fact187 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact189 : ¬(FirstCountableTopology (sp62)) :=
  propLogic13 _ _ _ Shared00.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact190 : ¬(SecondCountableTopology (sp62)) :=
  propLogic13 _ _ _ Shared00.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact191 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact192 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic48 _ _ _ _ fact187 fact157 fact191 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition193 : Nonempty TopologyByExample.KirchSpace := by
  have h412 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h412
private theorem fact194 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h413 : Nonempty TopologyByExample.KirchSpace := condition193
  propLogic0 _ _ fact192 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact195 : ¬(BaireSpace (sp62)) :=
  propLogic20 _ _ _ fact194 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact196 : T0Space TopologyByExample.KirchSpace :=
  propLogic3 _ _ fact157 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact197 : T0Space (sp62) :=
  propLogic56 _ _ _ Shared00.fact10 fact196 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact198 : TopologyByExample.TDSpace (sp34) :=
  propLogic18 _ _ _ Shared02.fact362 Shared01.fact542 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact199 : ¬(T1Space (sp34)) :=
  propLogic14 _ _ _ Shared01.fact545 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact200 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic14 _ _ _ Shared01.fact535 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact201 : ¬(T2Space (sp34)) :=
  propLogic14 _ _ _ Shared01.fact546 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact202 : TopologyByExample.DSpace (sp34) :=
  propLogic18 _ _ _ Shared02.fact371 Shared01.fact532 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact203 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic14 _ _ _ Shared01.fact547 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact204 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic14 _ _ _ Shared01.fact541 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact205 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic11 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact206 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic11 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact207 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic11 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact208 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic11 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact209 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic18 _ _ _ Shared02.fact367 Shared01.fact529 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact210 : ¬(CompactSpace (sp34)) :=
  propLogic11 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact211 : LocallyCompactSpace (sp34) :=
  propLogic18 _ _ _ Shared02.fact366 Shared01.fact536 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact212 : ¬(PrespectralSpace (sp34)) :=
  propLogic11 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact213 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic14 _ _ _ Shared01.fact526 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact214 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic11 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact215 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic11 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact216 : ¬(Finite (sp34)) :=
  propLogic11 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact217 : ¬(Countable (sp34)) :=
  propLogic11 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact218 : FirstCountableTopology (sp34) :=
  propLogic18 _ _ _ Shared02.fact373 Shared01.fact534 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact219 : ¬(SecondCountableTopology (sp34)) :=
  propLogic11 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact220 : ¬(BaireSpace (sp34)) :=
  propLogic14 _ _ _ Shared01.fact524 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact221 : T0Space (sp34) :=
  propLogic18 _ _ _ Shared02.fact378 Shared01.fact543 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact222 : TopologyByExample.TDSpace (sp39) :=
  propLogic18 _ _ _ Shared02.fact362 Shared03.fact619 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact223 : T1Space (sp39) :=
  propLogic18 _ _ _ Shared02.fact345 Shared03.fact622 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact224 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic14 _ _ _ Shared03.fact610 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact225 : ¬(T2Space (sp39)) :=
  propLogic14 _ _ _ Shared03.fact623 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact226 : TopologyByExample.DSpace (sp39) :=
  propLogic18 _ _ _ Shared02.fact371 Shared03.fact605 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact227 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic14 _ _ _ Shared03.fact624 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact228 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic14 _ _ _ Shared03.fact617 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact229 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic11 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact230 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic11 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact231 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic11 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact232 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic11 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact233 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic18 _ _ _ Shared02.fact367 Shared03.fact602 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact234 : ¬(CompactSpace (sp39)) :=
  propLogic11 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact235 : LocallyCompactSpace (sp39) :=
  propLogic18 _ _ _ Shared02.fact366 Shared03.fact611 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact236 : ¬(PrespectralSpace (sp39)) :=
  propLogic11 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact237 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic14 _ _ _ Shared03.fact594 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact238 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic11 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact239 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic11 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact240 : ¬(Finite (sp39)) :=
  propLogic11 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact241 : ¬(Countable (sp39)) :=
  propLogic11 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact242 : FirstCountableTopology (sp39) :=
  propLogic18 _ _ _ Shared02.fact373 Shared03.fact609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact243 : ¬(SecondCountableTopology (sp39)) :=
  propLogic11 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact244 : ¬(BaireSpace (sp39)) :=
  propLogic14 _ _ _ Shared03.fact592 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact245 : T0Space (sp39) :=
  propLogic18 _ _ _ Shared02.fact378 Shared03.fact621 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact246 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1033 («conditional_rule.open-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition247 : Nonempty TopologyByExample.LongRay := by
  have h520 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h520
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition248 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := by
  have h521 : Nonempty TopologyByExample.LongRay := condition247
  let : Nonempty TopologyByExample.LongRay := h521
  have h519 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := inferInstance
  exact h519
private theorem fact249 : ¬(T1Space (sp8)) :=
  have _h522 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition248
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact250 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h525 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition248
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact251 : ¬(T2Space (sp8)) :=
  have _h528 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition248
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact252 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1021 («conditional_rule.open-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact253 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1037 («conditional_rule.open-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact254 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1031 («conditional_rule.open-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact255 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic15 _ _ Shared02.fact1007 («conditional_rule.open-extension-alexandrov» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact256 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1028 («conditional_rule.open-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact257 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1008 («conditional_rule.open-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact258 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1012 («conditional_rule.open-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact259 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic19 _ _ Shared02.fact1018 («conditional_rule.open-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact260 : CompactSpace (sp8) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact261 : LocallyCompactSpace (sp8) :=
  propLogic19 _ _ Shared02.fact1026 («conditional_rule.open-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact262 : ¬(PrespectralSpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1016 («conditional_rule.open-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact263 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1014 («conditional_rule.open-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact264 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1027 («conditional_rule.open-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact265 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h557 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition248
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact266 : ¬(Finite (sp8)) :=
  propLogic15 _ _ Shared02.fact1022 («conditional_rule.open-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact267 : ¬(Countable (sp8)) :=
  propLogic15 _ _ Shared02.fact1019 («conditional_rule.open-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact268 : FirstCountableTopology (sp8) :=
  propLogic19 _ _ Shared02.fact1024 («conditional_rule.open-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact269 : ¬(SecondCountableTopology (sp8)) :=
  propLogic15 _ _ Shared02.fact1029 («conditional_rule.open-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact270 : ¬(BaireSpace (sp8)) :=
  propLogic15 _ _ Shared02.fact1011 («conditional_rule.open-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact271 : T0Space (sp8) :=
  propLogic19 _ _ Shared02.fact1035 («conditional_rule.open-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact272 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic20 _ _ _ Shared02.fact902 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact273 : ¬(T1Space (sp61)) :=
  propLogic20 _ _ _ Shared02.fact903 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact274 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic20 _ _ _ Shared02.fact898 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact275 : ¬(T2Space (sp61)) :=
  propLogic20 _ _ _ Shared02.fact904 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact276 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic20 _ _ _ Shared02.fact894 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact277 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic20 _ _ _ Shared02.fact897 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact278 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic20 _ _ _ Shared02.fact901 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact279 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic13 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact280 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic13 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact281 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic13 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact282 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic13 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact283 : TopologyByExample.CoreCompactSpace (sp61) :=
  propLogic56 _ _ _ Shared02.fact367 Shared02.fact893 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact284 : ¬(CompactSpace (sp61)) :=
  propLogic13 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact285 : LocallyCompactSpace (sp61) :=
  propLogic56 _ _ _ Shared02.fact366 Shared02.fact892 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact286 : ¬(PrespectralSpace (sp61)) :=
  propLogic13 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact287 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic56 _ _ _ Shared02.fact364 Shared02.fact890 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact288 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic13 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact289 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic13 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact290 : ¬(Finite (sp61)) :=
  propLogic13 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact291 : ¬(Countable (sp61)) :=
  propLogic13 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact292 : FirstCountableTopology (sp61) :=
  propLogic56 _ _ _ Shared02.fact373 Shared02.fact896 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact293 : ¬(SecondCountableTopology (sp61)) :=
  propLogic13 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact294 : ¬(BaireSpace (sp61)) :=
  propLogic20 _ _ _ Shared02.fact888 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact295 : T0Space (sp61) :=
  propLogic56 _ _ _ Shared02.fact378 Shared02.fact882 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.RealScottSpace)))
private theorem fact296 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic14 _ _ _ Shared00.fact576 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact297 : ¬(T1Space (sp42)) :=
  propLogic14 _ _ _ Shared00.fact579 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact298 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic14 _ _ _ Shared00.fact569 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact299 : ¬(T2Space (sp42)) :=
  propLogic14 _ _ _ Shared00.fact581 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact300 : TopologyByExample.DSpace (sp42) :=
  propLogic18 _ _ _ Shared02.fact371 Shared00.fact560 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact301 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic14 _ _ _ Shared00.fact582 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact302 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic14 _ _ _ Shared00.fact575 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact303 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic11 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact304 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic11 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact305 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic11 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact306 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic11 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact307 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic18 _ _ _ Shared02.fact367 Shared00.fact558 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact308 : ¬(CompactSpace (sp42)) :=
  propLogic11 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact309 : LocallyCompactSpace (sp42) :=
  propLogic18 _ _ _ Shared02.fact366 Shared00.fact570 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact310 : ¬(PrespectralSpace (sp42)) :=
  propLogic11 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact311 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic18 _ _ _ Shared02.fact364 Shared00.fact551 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact312 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic11 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact313 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic11 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact314 : ¬(Finite (sp42)) :=
  propLogic11 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact315 : ¬(Countable (sp42)) :=
  propLogic11 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact316 : FirstCountableTopology (sp42) :=
  propLogic18 _ _ _ Shared02.fact373 Shared00.fact567 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact317 : ¬(SecondCountableTopology (sp42)) :=
  propLogic11 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact318 : ¬(BaireSpace (sp42)) :=
  propLogic14 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact319 : T0Space (sp42) :=
  propLogic18 _ _ _ Shared02.fact378 Shared00.fact578 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact320 : TopologyByExample.TDSpace (sp47) :=
  propLogic56 _ _ _ Shared02.fact362 Shared01.fact335 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact321 : ¬(T1Space (sp47)) :=
  propLogic20 _ _ _ Shared01.fact337 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact322 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic20 _ _ _ Shared01.fact330 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact323 : ¬(T2Space (sp47)) :=
  propLogic20 _ _ _ Shared01.fact338 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact324 : TopologyByExample.DSpace (sp47) :=
  propLogic56 _ _ _ Shared02.fact371 Shared01.fact327 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact325 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic20 _ _ _ Shared01.fact339 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact326 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic20 _ _ _ Shared01.fact334 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact327 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic13 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact328 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact329 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact330 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact331 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic56 _ _ _ Shared02.fact367 Shared01.fact325 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact332 : ¬(CompactSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact333 : LocallyCompactSpace (sp47) :=
  propLogic56 _ _ _ Shared02.fact366 Shared01.fact331 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact334 : ¬(PrespectralSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact335 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic56 _ _ _ Shared02.fact364 Shared01.fact323 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact336 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact337 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic13 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact338 : ¬(Finite (sp47)) :=
  propLogic13 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact339 : ¬(Countable (sp47)) :=
  propLogic13 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact340 : FirstCountableTopology (sp47) :=
  propLogic56 _ _ _ Shared02.fact373 Shared01.fact329 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact341 : ¬(SecondCountableTopology (sp47)) :=
  propLogic13 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact342 : ¬(BaireSpace (sp47)) :=
  propLogic20 _ _ _ Shared01.fact321 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact343 : T0Space (sp47) :=
  propLogic56 _ _ _ Shared02.fact378 Shared01.fact336 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact344 : TopologyByExample.TDSpace (sp66) :=
  propLogic39 _ _ _ Shared02.fact362 Shared03.fact618 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact345 : T1Space (sp66) :=
  propLogic39 _ _ _ Shared02.fact345 Shared03.fact588 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact346 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic38 _ _ _ Shared02.fact807 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact347 : ¬(T2Space (sp66)) :=
  propLogic38 _ _ _ Shared02.fact818 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact348 : TopologyByExample.DSpace (sp66) :=
  propLogic39 _ _ _ Shared02.fact371 Shared03.fact604 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact349 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact350 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact351 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic38 _ _ _ Shared02.fact761 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact352 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic38 _ _ _ Shared02.fact782 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact353 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic38 _ _ _ Shared02.fact764 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact354 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic38 _ _ _ Shared02.fact763 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact355 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic39 _ _ _ Shared02.fact367 Shared03.fact601 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact356 : ¬(CompactSpace (sp66)) :=
  propLogic40 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact357 : LocallyCompactSpace (sp66) :=
  propLogic39 _ _ _ Shared02.fact366 Shared03.fact600 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact358 : ¬(PrespectralSpace (sp66)) :=
  propLogic40 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact359 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic39 _ _ _ Shared02.fact364 Shared01.fact16 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact360 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic40 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact361 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic38 _ _ _ Shared02.fact822 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact362 : ¬(Finite (sp66)) :=
  propLogic38 _ _ _ Shared02.fact804 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact363 : ¬(Countable (sp66)) :=
  propLogic40 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact364 : FirstCountableTopology (sp66) :=
  propLogic39 _ _ _ Shared02.fact373 Shared03.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact365 : ¬(SecondCountableTopology (sp66)) :=
  propLogic40 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact366 : ¬(BaireSpace (sp66)) :=
  propLogic38 _ _ _ Shared03.fact591 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact367 : T0Space (sp66) :=
  propLogic39 _ _ _ Shared02.fact378 Shared03.fact620 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact368 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic15 _ _ fact272 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition369 : Nonempty (sp61) := by
  have h767 : Nonempty TopologyByExample.LongRay := condition247
  let : Nonempty TopologyByExample.LongRay := h767
  have h766 : Nonempty (sp61) := inferInstance
  exact h766
private theorem fact370 : ¬(T1Space (sp37)) :=
  have _h768 : Nonempty (sp61) := condition369
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact371 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h771 : Nonempty (sp61) := condition369
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact372 : ¬(T2Space (sp37)) :=
  have _h774 : Nonempty (sp61) := condition369
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact373 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic15 _ _ fact276 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact374 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic15 _ _ fact277 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact375 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic15 _ _ fact278 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact376 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic15 _ _ fact279 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact377 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic15 _ _ fact280 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact378 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic15 _ _ fact281 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact379 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic15 _ _ fact282 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact380 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic19 _ _ fact283 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact381 : CompactSpace (sp37) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact382 : LocallyCompactSpace (sp37) :=
  propLogic19 _ _ fact285 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact383 : ¬(PrespectralSpace (sp37)) :=
  propLogic15 _ _ fact286 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact384 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic19 _ _ fact287 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact385 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic15 _ _ fact288 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact386 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h803 : Nonempty (sp61) := condition369
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact387 : ¬(Finite (sp37)) :=
  propLogic15 _ _ fact290 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact388 : ¬(Countable (sp37)) :=
  propLogic15 _ _ fact291 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact389 : FirstCountableTopology (sp37) :=
  propLogic19 _ _ fact292 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact390 : ¬(SecondCountableTopology (sp37)) :=
  propLogic15 _ _ fact293 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact391 : ¬(BaireSpace (sp37)) :=
  propLogic15 _ _ fact294 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact392 : T0Space (sp37) :=
  propLogic19 _ _ fact295 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact393 : TopologyByExample.TDSpace (sp48) :=
  propLogic19 _ _ fact344 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition394 : Nonempty (sp66) := by
  have h821 : Nonempty TopologyByExample.LongRay := condition247
  let : Nonempty TopologyByExample.LongRay := h821
  have h820 : Nonempty (sp66) := inferInstance
  exact h820
private theorem fact395 : ¬(T1Space (sp48)) :=
  have _h822 : Nonempty (sp66) := condition394
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact396 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h825 : Nonempty (sp66) := condition394
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact397 : ¬(T2Space (sp48)) :=
  have _h828 : Nonempty (sp66) := condition394
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact398 : TopologyByExample.DSpace (sp48) :=
  propLogic19 _ _ fact348 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact399 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic15 _ _ fact349 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact400 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic15 _ _ fact350 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact401 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic15 _ _ fact351 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact402 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic15 _ _ fact352 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact403 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic15 _ _ fact353 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact404 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic15 _ _ fact354 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact405 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic19 _ _ fact355 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact406 : CompactSpace (sp48) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact407 : LocallyCompactSpace (sp48) :=
  propLogic19 _ _ fact357 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact408 : ¬(PrespectralSpace (sp48)) :=
  propLogic15 _ _ fact358 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact409 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic19 _ _ fact359 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact410 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic15 _ _ fact360 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact411 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h857 : Nonempty (sp66) := condition394
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact412 : ¬(Finite (sp48)) :=
  propLogic15 _ _ fact362 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact413 : ¬(Countable (sp48)) :=
  propLogic15 _ _ fact363 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact414 : FirstCountableTopology (sp48) :=
  propLogic19 _ _ fact364 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact415 : ¬(SecondCountableTopology (sp48)) :=
  propLogic15 _ _ fact365 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact416 : ¬(BaireSpace (sp48)) :=
  propLogic15 _ _ fact366 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact417 : T0Space (sp48) :=
  propLogic19 _ _ fact367 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact418 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h872 : Nonempty (sp68) := condition32
  have _h873 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared01.fact239 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact419 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h876 : Nonempty (sp68) := condition32
  have _h877 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic23 _ _ _ _ _ Shared01.fact259 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact420 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h880 : Nonempty (sp68) := condition32
  have _h881 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared01.fact238 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact421 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h884 : Nonempty (sp68) := condition32
  have _h885 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared01.fact244 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact422 : ¬(PrespectralSpace (sp51)) :=
  have _h888 : Nonempty (sp68) := condition32
  have _h889 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared01.fact237 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact423 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h892 : Nonempty (sp68) := condition32
  have _h893 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared01.fact256 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact424 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h896 : Nonempty (sp68) := condition32
  have _h897 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared01.fact263 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact425 : ¬(Finite (sp51)) :=
  have _h900 : Nonempty (sp68) := condition32
  have _h901 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared01.fact257 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact426 : ¬(Countable (sp51)) :=
  have _h904 : Nonempty (sp68) := condition32
  have _h905 : Nonempty TopologyByExample.NatUpperSpace := condition33
  propLogic13 _ _ _ Shared01.fact254 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact427 : FirstCountableTopology (sp68) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact428 : FirstCountableTopology (sp51) :=
  propLogic17 _ _ _ fact427 Shared03.fact784 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact429 : SecondCountableTopology (sp68) :=
  have h912 : Finite Bool := inferInstance
  let : Finite Bool := h912
  have h913 : Countable Bool := (by
    let I := Bool
    let h_finite := h912
    exact (inferInstance))
  let : Countable Bool := h913
  (by
    let I := Bool
    let h_finite := h912
    let h_countable := h913
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact430 : SecondCountableTopology (sp51) :=
  propLogic17 _ _ _ fact429 Shared03.fact1113 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp68)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact431 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic14 _ _ _ Shared00.fact576 («conditional_rule.sum-t-d» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact432 : ¬(T1Space (sp30)) :=
  propLogic14 _ _ _ Shared00.fact579 («conditional_rule.sum-t1» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : ¬(TopologyByExample.KCSpace (sp30)) :=
  propLogic11 _ _ _ Shared01.fact258 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : ¬(T2Space (sp30)) :=
  propLogic11 _ _ _ Shared01.fact262 («conditional_rule.sum-t2» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : TopologyByExample.DSpace (sp30) :=
  propLogic18 _ _ _ Shared01.fact255 Shared00.fact560 («conditional_rule.sum-d-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic14 _ _ _ Shared00.fact582 («conditional_rule.sum-well-filtered» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic14 _ _ _ Shared00.fact575 («conditional_rule.sum-sober» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact438 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic11 _ _ _ Shared01.fact239 («conditional_rule.sum-alexandrov» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact439 : ¬(TopologyByExample.ScottTopologySpace (sp30)) :=
  propLogic11 _ _ _ Shared01.fact259 («conditional_rule.sum-scott» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact440 : ¬(TopologyByExample.BSpace (sp30)) :=
  propLogic11 _ _ _ Shared01.fact238 («conditional_rule.sum-b-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact441 : ¬(TopologyByExample.CSpace (sp30)) :=
  propLogic11 _ _ _ Shared01.fact244 («conditional_rule.sum-c-space» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact442 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic18 _ _ _ Shared01.fact252 Shared00.fact558 («conditional_rule.sum-core-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact443 : ¬(CompactSpace (sp30)) :=
  propLogic11 _ _ _ Shared01.fact248 («conditional_rule.sum-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact444 : LocallyCompactSpace (sp30) :=
  propLogic18 _ _ _ Shared01.fact251 Shared00.fact570 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact445 : ¬(PrespectralSpace (sp30)) :=
  propLogic11 _ _ _ Shared01.fact237 («conditional_rule.sum-compact-open-basis» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact446 : ¬(TopologyByExample.CoherentSpace (sp30)) :=
  propLogic11 _ _ _ Shared01.fact245 («conditional_rule.sum-coherent» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact447 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic11 _ _ _ Shared01.fact256 («conditional_rule.sum-noetherian» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : ¬(ZeroDimensionalSpace (sp30)) :=
  propLogic11 _ _ _ Shared01.fact263 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact449 : ¬(Finite (sp30)) :=
  propLogic11 _ _ _ Shared01.fact257 («conditional_rule.sum-finite» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact450 : ¬(Countable (sp30)) :=
  propLogic11 _ _ _ Shared01.fact254 («conditional_rule.sum-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact451 : FirstCountableTopology (sp30) :=
  propLogic18 _ _ _ fact427 Shared00.fact567 («conditional_rule.sum-first-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact452 : SecondCountableTopology (sp30) :=
  propLogic18 _ _ _ fact429 Shared00.fact574 («conditional_rule.sum-second-countable» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact453 : ¬(BaireSpace (sp30)) :=
  propLogic14 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : T0Space (sp30) :=
  propLogic18 _ _ _ Shared01.fact261 Shared00.fact578 («conditional_rule.sum-t0» (X := (sp68)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact455 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic11 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact456 : ¬(T1Space (sp6)) :=
  propLogic11 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact457 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic11 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact458 : ¬(T2Space (sp6)) :=
  propLogic11 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact459 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact424 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact460 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic14 _ _ _ fact459 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact461 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact450 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact462 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic14 _ _ _ fact461 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact463 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact442 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact464 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic14 _ _ _ fact463 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact465 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic11 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact466 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact437 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact467 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic14 _ _ _ fact466 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact468 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact408 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact469 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic14 _ _ _ fact468 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact470 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact411 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact471 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic14 _ _ _ fact470 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact472 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic18 _ _ _ Shared03.fact960 Shared01.fact421 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact473 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic18 _ _ _ Shared03.fact119 fact472 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact474 : ¬(CompactSpace (sp26)) :=
  propLogic11 _ _ _ Shared03.fact955 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact475 : ¬(CompactSpace (sp6)) :=
  propLogic14 _ _ _ fact474 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact476 : LocallyCompactSpace (sp26) :=
  propLogic18 _ _ _ Shared03.fact959 Shared01.fact433 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact477 : LocallyCompactSpace (sp6) :=
  propLogic18 _ _ _ Shared03.fact118 fact476 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact478 : PrespectralSpace (sp26) :=
  propLogic18 _ _ _ Shared03.fact957 Shared01.fact418 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact479 : PrespectralSpace (sp6) :=
  propLogic18 _ _ _ Shared03.fact543 fact478 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact480 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact413 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact481 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic14 _ _ _ fact480 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact482 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic11 _ _ _ Shared03.fact974 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact483 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic14 _ _ _ fact482 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact484 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic11 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact485 : ¬(Finite (sp6)) :=
  propLogic11 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact486 : ¬(Countable (sp26)) :=
  propLogic14 _ _ _ Shared01.fact423 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact487 : ¬(Countable (sp6)) :=
  propLogic14 _ _ _ fact486 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact488 : FirstCountableTopology (sp26) :=
  propLogic18 _ _ _ Shared03.fact965 Shared01.fact430 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact489 : FirstCountableTopology (sp6) :=
  propLogic18 _ _ _ Shared03.fact558 fact488 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact490 : SecondCountableTopology (sp26) :=
  propLogic18 _ _ _ Shared03.fact977 Shared01.fact439 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact491 : SecondCountableTopology (sp6) :=
  propLogic18 _ _ _ Shared03.fact557 fact490 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact492 : ¬(BaireSpace (sp26)) :=
  propLogic14 _ _ _ Shared01.fact410 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact493 : ¬(BaireSpace (sp6)) :=
  propLogic14 _ _ _ fact492 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact494 : T0Space (sp26) :=
  propLogic18 _ _ _ Shared03.fact981 Shared01.fact446 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact495 : T0Space (sp6) :=
  propLogic18 _ _ _ Shared03.fact167 fact494 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp26)))
private theorem fact496 : TopologyByExample.TDSpace (sp26) :=
  propLogic18 _ _ _ Shared02.fact338 Shared01.fact444 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact497 : ¬(T1Space (sp26)) :=
  propLogic11 _ _ _ Shared03.fact986 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact498 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic11 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact499 : ¬(T2Space (sp26)) :=
  propLogic11 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact500 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic14 _ _ _ Shared01.fact405 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact501 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic11 _ _ _ Shared03.fact970 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact502 : ¬(Finite (sp26)) :=
  propLogic11 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact503 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact576 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact504 : ¬(T1Space (sp10)) :=
  propLogic13 _ _ _ Shared00.fact579 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact505 : ¬(TopologyByExample.KCSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact569 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact506 : ¬(T2Space (sp10)) :=
  propLogic13 _ _ _ Shared00.fact581 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact507 : TopologyByExample.DSpace (sp50) :=
  propLogic37 _ _ _ Shared02.fact324 Shared03.fact29 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact508 : TopologyByExample.DSpace (sp10) :=
  propLogic56 _ _ _ Shared00.fact560 fact507 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact509 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact582 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact510 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact575 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact511 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic13 _ _ _ Shared00.fact535 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact512 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact573 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact513 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact542 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact514 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact548 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact515 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic37 _ _ _ Shared03.fact960 Shared03.fact27 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact516 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic56 _ _ _ Shared00.fact558 fact515 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition517 : Nonempty TopologyByExample.KhalimskyLine := by
  have h1089 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h1089
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition518 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h1091 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h1091
private theorem fact519 : ¬(CompactSpace (sp50)) :=
  have _h1090 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h1092 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic40 _ _ _ Shared03.fact955 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact520 : ¬(CompactSpace (sp10)) :=
  propLogic20 _ _ _ fact519 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact521 : LocallyCompactSpace (sp50) :=
  propLogic37 _ _ _ Shared03.fact959 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact522 : LocallyCompactSpace (sp10) :=
  propLogic56 _ _ _ Shared00.fact570 fact521 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact523 : PrespectralSpace (sp50) :=
  propLogic37 _ _ _ Shared03.fact957 Shared03.fact20 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact524 : PrespectralSpace (sp10) :=
  propLogic56 _ _ _ Shared00.fact555 fact523 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact525 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h1105 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h1106 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic51 _ _ _ _ _ Shared03.fact25 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact526 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic20 _ _ _ fact525 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact527 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h1111 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h1112 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic38 _ _ _ Shared03.fact34 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact528 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic20 _ _ _ fact527 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact529 : ¬(ZeroDimensionalSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact585 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact530 : ¬(Finite (sp10)) :=
  propLogic13 _ _ _ Shared00.fact564 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact531 : ¬(Countable (sp50)) :=
  have _h1121 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h1122 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic38 _ _ _ Shared03.fact28 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact532 : ¬(Countable (sp10)) :=
  propLogic20 _ _ _ fact531 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact533 : FirstCountableTopology (sp50) :=
  propLogic37 _ _ _ Shared03.fact965 Shared03.fact32 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact534 : FirstCountableTopology (sp10) :=
  propLogic56 _ _ _ Shared00.fact567 fact533 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact535 : SecondCountableTopology (sp50) :=
  propLogic37 _ _ _ Shared03.fact977 Shared03.fact31 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact536 : SecondCountableTopology (sp10) :=
  propLogic56 _ _ _ Shared00.fact574 fact535 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact537 : ¬(BaireSpace (sp10)) :=
  propLogic13 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact538 : T0Space (sp50) :=
  propLogic37 _ _ _ Shared03.fact981 Shared03.fact37 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact539 : T0Space (sp10) :=
  propLogic56 _ _ _ Shared00.fact578 fact538 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact540 : TopologyByExample.TDSpace (sp33) :=
  propLogic18 _ _ _ Shared02.fact338 Shared03.fact619 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact541 : ¬(T1Space (sp33)) :=
  propLogic11 _ _ _ Shared03.fact986 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact542 : ¬(TopologyByExample.KCSpace (sp33)) :=
  propLogic11 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact543 : ¬(T2Space (sp33)) :=
  propLogic11 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact544 : TopologyByExample.DSpace (sp33) :=
  propLogic18 _ _ _ Shared02.fact324 Shared03.fact605 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact545 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic14 _ _ _ Shared03.fact624 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact546 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic14 _ _ _ Shared03.fact617 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact547 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic14 _ _ _ Shared03.fact585 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact548 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic14 _ _ _ Shared03.fact613 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact549 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic14 _ _ _ Shared03.fact586 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact550 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic14 _ _ _ Shared03.fact593 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact551 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic18 _ _ _ Shared03.fact960 Shared03.fact602 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact552 : ¬(CompactSpace (sp33)) :=
  propLogic11 _ _ _ Shared03.fact955 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact553 : LocallyCompactSpace (sp33) :=
  propLogic18 _ _ _ Shared03.fact959 Shared03.fact611 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact554 : PrespectralSpace (sp33) :=
  propLogic18 _ _ _ Shared03.fact957 Shared03.fact599 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact555 : ¬(TopologyByExample.CoherentSpace (sp33)) :=
  propLogic14 _ _ _ Shared03.fact594 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact556 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic11 _ _ _ Shared03.fact974 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact557 : ¬(ZeroDimensionalSpace (sp33)) :=
  propLogic11 _ _ _ Shared03.fact970 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact558 : ¬(Finite (sp33)) :=
  propLogic11 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact559 : ¬(Countable (sp33)) :=
  propLogic14 _ _ _ Shared03.fact603 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact560 : FirstCountableTopology (sp33) :=
  propLogic18 _ _ _ Shared03.fact965 Shared03.fact609 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact561 : SecondCountableTopology (sp33) :=
  propLogic18 _ _ _ Shared03.fact977 Shared03.fact614 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact562 : ¬(BaireSpace (sp33)) :=
  propLogic14 _ _ _ Shared03.fact592 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact563 : T0Space (sp33) :=
  propLogic18 _ _ _ Shared03.fact981 Shared03.fact621 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact564 : TopologyByExample.TDSpace (sp59) :=
  propLogic56 _ _ _ Shared01.fact232 Shared03.fact791 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact565 : ¬(T1Space (sp59)) :=
  propLogic20 _ _ _ Shared03.fact716 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact566 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact702 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact567 : ¬(T2Space (sp59)) :=
  propLogic20 _ _ _ Shared03.fact718 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact568 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact215 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact569 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact709 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact570 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact710 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact571 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic13 _ _ _ Shared01.fact205 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact572 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact233 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact573 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact211 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact574 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact210 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact575 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact222 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact576 : ¬(CompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact217 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact577 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact209 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact578 : ¬(PrespectralSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact218 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact579 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic56 _ _ _ Shared01.fact214 Shared03.fact1133 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact580 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact231 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact581 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic13 _ _ _ Shared01.fact236 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact582 : ¬(Finite (sp59)) :=
  propLogic13 _ _ _ Shared01.fact228 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact583 : ¬(Countable (sp59)) :=
  propLogic13 _ _ _ Shared01.fact225 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact584 : FirstCountableTopology (sp59) :=
  propLogic56 _ _ _ Shared01.fact230 Shared03.fact784 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact585 : SecondCountableTopology (sp59) :=
  propLogic56 _ _ _ Shared01.fact229 Shared03.fact1113 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact586 : ¬(BaireSpace (sp59)) :=
  propLogic20 _ _ _ Shared03.fact682 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact587 : T0Space (sp59) :=
  propLogic56 _ _ _ Shared01.fact234 Shared03.fact255 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact588 : TopologyByExample.TDSpace (sp36) :=
  propLogic19 _ _ fact564 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition589 : Nonempty (sp59) := by
  have h1239 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h1239
  have h1238 : Nonempty (sp59) := inferInstance
  exact h1238
private theorem fact590 : ¬(T1Space (sp36)) :=
  have _h1240 : Nonempty (sp59) := condition589
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact591 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h1243 : Nonempty (sp59) := condition589
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact592 : ¬(T2Space (sp36)) :=
  have _h1246 : Nonempty (sp59) := condition589
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact593 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic15 _ _ fact568 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact594 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic15 _ _ fact569 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact595 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic15 _ _ fact570 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact596 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic15 _ _ fact571 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact597 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic15 _ _ fact572 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact598 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic15 _ _ fact573 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact599 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic15 _ _ fact574 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact600 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic15 _ _ fact575 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact601 : CompactSpace (sp36) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact602 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic15 _ _ fact577 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact603 : ¬(PrespectralSpace (sp36)) :=
  propLogic15 _ _ fact578 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact604 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic19 _ _ fact579 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact605 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic15 _ _ fact580 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact606 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h1275 : Nonempty (sp59) := condition589
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact607 : ¬(Finite (sp36)) :=
  propLogic15 _ _ fact582 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact608 : ¬(Countable (sp36)) :=
  propLogic15 _ _ fact583 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact609 : FirstCountableTopology (sp36) :=
  propLogic19 _ _ fact584 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact610 : SecondCountableTopology (sp36) :=
  propLogic19 _ _ fact585 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact611 : ¬(BaireSpace (sp36)) :=
  propLogic15 _ _ fact586 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact612 : T0Space (sp36) :=
  propLogic19 _ _ fact587 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact613 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact614 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1292 : Nonempty TopologyByExample.KirchSpace := condition193
  propLogic1 _ _ fact191 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact615 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic57 _ _ _ fact613 fact614 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact616 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic28 _ _ _ fact157 fact615 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact617 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic10 _ _ _ fact158 fact616 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact618 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic25 _ _ _ fact156 fact182 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact619 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact618 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact620 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact619 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact621 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact620 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact622 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic9 _ _ _ fact168 fact619 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact623 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact624 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic120 _ _ _ _ fact623 fact156 fact182 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact625 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact624 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact626 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic0 _ _ fact619 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact627 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact625 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact628 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic121 _ _ _ fact191 fact614 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact629 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic28 _ _ _ fact196 fact628 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact630 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic34 _ _ _ fact187 fact623 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact631 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic11 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact632 : ¬(T1Space (sp15)) :=
  propLogic11 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact633 : ¬(TopologyByExample.KCSpace (sp15)) :=
  propLogic11 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact634 : ¬(T2Space (sp15)) :=
  propLogic11 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact635 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic14 _ _ _ Shared02.fact779 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact636 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic14 _ _ _ fact635 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact637 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic14 _ _ _ Shared02.fact788 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact638 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic14 _ _ _ fact637 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact639 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic14 _ _ _ Shared02.fact785 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact640 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic14 _ _ _ fact639 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact641 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic11 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact642 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic14 _ _ _ Shared02.fact783 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact643 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic14 _ _ _ fact642 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact644 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic14 _ _ _ Shared02.fact765 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact645 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic14 _ _ _ fact644 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact646 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic14 _ _ _ Shared02.fact767 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact647 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic14 _ _ _ fact646 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact648 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic18 _ _ _ Shared03.fact960 Shared02.fact777 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact649 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic18 _ _ _ Shared03.fact119 fact648 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact650 : ¬(CompactSpace (sp40)) :=
  propLogic11 _ _ _ Shared03.fact955 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact651 : ¬(CompactSpace (sp15)) :=
  propLogic14 _ _ _ fact650 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact652 : LocallyCompactSpace (sp40) :=
  propLogic18 _ _ _ Shared03.fact959 Shared02.fact781 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact653 : LocallyCompactSpace (sp15) :=
  propLogic18 _ _ _ Shared03.fact118 fact652 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact654 : PrespectralSpace (sp40) :=
  propLogic18 _ _ _ Shared03.fact957 Shared02.fact774 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact655 : PrespectralSpace (sp15) :=
  propLogic18 _ _ _ Shared03.fact543 fact654 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact656 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic18 _ _ _ Shared03.fact951 Shared02.fact770 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact657 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic18 _ _ _ Shared02.fact1042 fact656 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact658 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic11 _ _ _ Shared03.fact974 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact659 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic14 _ _ _ fact658 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact660 : ¬(ZeroDimensionalSpace (sp15)) :=
  propLogic11 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact661 : ¬(Finite (sp15)) :=
  propLogic11 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact662 : Countable (sp40) :=
  propLogic18 _ _ _ Shared03.fact976 Shared02.fact778 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact663 : Countable (sp15) :=
  propLogic18 _ _ _ Shared03.fact127 fact662 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact664 : FirstCountableTopology (sp40) :=
  propLogic18 _ _ _ Shared03.fact965 Shared02.fact780 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact665 : FirstCountableTopology (sp15) :=
  propLogic18 _ _ _ Shared03.fact558 fact664 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact666 : SecondCountableTopology (sp40) :=
  propLogic18 _ _ _ Shared03.fact977 Shared02.fact784 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact667 : SecondCountableTopology (sp15) :=
  propLogic18 _ _ _ Shared03.fact557 fact666 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact668 : ¬(BaireSpace (sp40)) :=
  propLogic14 _ _ _ Shared02.fact766 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact669 : ¬(BaireSpace (sp15)) :=
  propLogic14 _ _ _ fact668 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact670 : T0Space (sp40) :=
  propLogic18 _ _ _ Shared03.fact981 Shared02.fact787 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact671 : T0Space (sp15) :=
  propLogic18 _ _ _ Shared03.fact167 fact670 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact672 : TopologyByExample.TDSpace (sp40) :=
  propLogic18 _ _ _ Shared02.fact338 Shared02.fact786 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact673 : ¬(T1Space (sp40)) :=
  propLogic11 _ _ _ Shared03.fact986 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact674 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic11 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact675 : ¬(T2Space (sp40)) :=
  propLogic11 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact676 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic14 _ _ _ Shared02.fact762 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact677 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic11 _ _ _ Shared03.fact970 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact678 : ¬(Finite (sp40)) :=
  propLogic11 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact679 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic14 _ _ _ Shared00.fact576 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact680 : ¬(T1Space (sp38)) :=
  propLogic11 _ _ _ Shared03.fact986 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact681 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic11 _ _ _ Shared03.fact971 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact682 : ¬(T2Space (sp38)) :=
  propLogic11 _ _ _ Shared03.fact991 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact683 : TopologyByExample.DSpace (sp38) :=
  propLogic18 _ _ _ Shared02.fact324 Shared00.fact560 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact684 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic14 _ _ _ Shared00.fact582 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact685 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic14 _ _ _ Shared00.fact575 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact686 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic14 _ _ _ Shared00.fact535 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact687 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic14 _ _ _ Shared00.fact573 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact688 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic14 _ _ _ Shared00.fact542 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact689 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic14 _ _ _ Shared00.fact548 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact690 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic18 _ _ _ Shared03.fact960 Shared00.fact558 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact691 : ¬(CompactSpace (sp38)) :=
  propLogic11 _ _ _ Shared03.fact955 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact692 : LocallyCompactSpace (sp38) :=
  propLogic18 _ _ _ Shared03.fact959 Shared00.fact570 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact693 : PrespectralSpace (sp38) :=
  propLogic18 _ _ _ Shared03.fact957 Shared00.fact555 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact694 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic18 _ _ _ Shared03.fact951 Shared00.fact551 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact695 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic11 _ _ _ Shared03.fact974 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact696 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic11 _ _ _ Shared03.fact970 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact697 : ¬(Finite (sp38)) :=
  propLogic11 _ _ _ Shared03.fact963 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact698 : Countable (sp38) :=
  propLogic18 _ _ _ Shared03.fact976 Shared00.fact559 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact699 : FirstCountableTopology (sp38) :=
  propLogic18 _ _ _ Shared03.fact965 Shared00.fact567 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact700 : SecondCountableTopology (sp38) :=
  propLogic18 _ _ _ Shared03.fact977 Shared00.fact574 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact701 : ¬(BaireSpace (sp38)) :=
  propLogic14 _ _ _ Shared00.fact547 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact702 : T0Space (sp38) :=
  propLogic18 _ _ _ Shared03.fact981 Shared00.fact578 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact703 : TopologyByExample.TDSpace (sp65) :=
  propLogic39 _ _ _ Shared02.fact338 Shared03.fact618 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact704 : ¬(T1Space (sp65)) :=
  propLogic40 _ _ _ Shared03.fact986 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact705 : ¬(TopologyByExample.KCSpace (sp65)) :=
  propLogic38 _ _ _ Shared02.fact807 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact706 : ¬(T2Space (sp65)) :=
  propLogic38 _ _ _ Shared02.fact818 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact707 : TopologyByExample.DSpace (sp65) :=
  propLogic39 _ _ _ Shared02.fact324 Shared03.fact604 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact708 : ¬(TopologyByExample.WellFilteredSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact615 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact709 : ¬(TopologyByExample.SoberSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact616 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact710 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic38 _ _ _ Shared02.fact761 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact711 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic38 _ _ _ Shared02.fact782 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact712 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic38 _ _ _ Shared02.fact764 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact713 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic38 _ _ _ Shared02.fact763 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact714 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic39 _ _ _ Shared03.fact960 Shared03.fact601 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact715 : ¬(CompactSpace (sp65)) :=
  propLogic40 _ _ _ Shared03.fact955 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact716 : LocallyCompactSpace (sp65) :=
  propLogic39 _ _ _ Shared03.fact959 Shared03.fact600 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact717 : PrespectralSpace (sp65) :=
  propLogic39 _ _ _ Shared03.fact957 Shared03.fact598 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact718 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic39 _ _ _ Shared03.fact951 Shared01.fact16 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact719 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic40 _ _ _ Shared03.fact974 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact720 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic38 _ _ _ Shared02.fact822 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact721 : ¬(Finite (sp65)) :=
  propLogic38 _ _ _ Shared02.fact804 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact722 : Countable (sp65) :=
  propLogic39 _ _ _ Shared03.fact976 Shared03.fact587 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact723 : FirstCountableTopology (sp65) :=
  propLogic39 _ _ _ Shared03.fact965 Shared03.fact608 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact724 : SecondCountableTopology (sp65) :=
  propLogic39 _ _ _ Shared03.fact977 Shared03.fact607 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact725 : ¬(BaireSpace (sp65)) :=
  propLogic38 _ _ _ Shared03.fact591 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact726 : T0Space (sp65) :=
  propLogic39 _ _ _ Shared03.fact981 Shared03.fact620 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact727 : ¬(TopologyByExample.TDSpace (sp28)) :=
  propLogic11 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact728 : ¬(T1Space (sp28)) :=
  propLogic11 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact729 : ¬(TopologyByExample.KCSpace (sp28)) :=
  propLogic11 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact730 : ¬(T2Space (sp28)) :=
  propLogic11 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact731 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic14 _ _ _ Shared00.fact903 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact732 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic14 _ _ _ Shared00.fact938 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact733 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic14 _ _ _ Shared00.fact926 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact734 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic11 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact735 : TopologyByExample.ScottTopologySpace (sp28) :=
  propLogic18 _ _ _ Shared02.fact1053 Shared00.fact920 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact736 : TopologyByExample.BSpace (sp57) :=
  propLogic56 _ _ _ Shared03.fact947 Shared03.fact1091 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact737 : TopologyByExample.BSpace (sp28) :=
  propLogic18 _ _ _ Shared03.fact116 fact736 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact738 : TopologyByExample.CSpace (sp57) :=
  propLogic56 _ _ _ Shared03.fact949 Shared03.fact1095 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact739 : TopologyByExample.CSpace (sp28) :=
  propLogic18 _ _ _ Shared03.fact117 fact738 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact740 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic18 _ _ _ Shared03.fact119 Shared00.fact902 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact741 : ¬(CompactSpace (sp28)) :=
  propLogic14 _ _ _ Shared00.fact898 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact742 : LocallyCompactSpace (sp28) :=
  propLogic18 _ _ _ Shared03.fact118 Shared00.fact914 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact743 : PrespectralSpace (sp28) :=
  propLogic18 _ _ _ Shared03.fact543 Shared00.fact901 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact744 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic56 _ _ _ Shared03.fact951 Shared03.fact1133 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact745 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic18 _ _ _ Shared02.fact1042 fact744 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact746 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic14 _ _ _ Shared00.fact915 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact747 : ¬(ZeroDimensionalSpace (sp28)) :=
  propLogic11 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact748 : ¬(Finite (sp28)) :=
  propLogic11 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact749 : Countable (sp57) :=
  propLogic56 _ _ _ Shared03.fact976 Shared03.fact211 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact750 : Countable (sp28) :=
  propLogic18 _ _ _ Shared03.fact127 fact749 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact751 : FirstCountableTopology (sp28) :=
  propLogic18 _ _ _ Shared03.fact558 Shared00.fact907 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact752 : SecondCountableTopology (sp28) :=
  propLogic18 _ _ _ Shared03.fact557 Shared00.fact923 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact753 : ¬(BaireSpace (sp28)) :=
  propLogic14 _ _ _ Shared00.fact897 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact754 : T0Space (sp28) :=
  propLogic18 _ _ _ Shared03.fact167 Shared00.fact927 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp57)))
private theorem fact755 : TopologyByExample.TDSpace (sp57) :=
  propLogic56 _ _ _ Shared02.fact338 Shared03.fact791 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact756 : AlexandrovDiscrete (sp57) :=
  propLogic56 _ _ _ Shared03.fact946 Shared03.fact203 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact757 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic15 _ _ fact679 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition758 : Nonempty (sp38) := by
  have h1578 : Nonempty TopologyByExample.KhalimskyLine := condition517
  let : Nonempty TopologyByExample.KhalimskyLine := h1578
  have h1577 : Nonempty (sp38) := inferInstance
  exact h1577
private theorem fact759 : ¬(T1Space (sp18)) :=
  have _h1579 : Nonempty (sp38) := condition758
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact760 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1582 : Nonempty (sp38) := condition758
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact761 : ¬(T2Space (sp18)) :=
  have _h1585 : Nonempty (sp38) := condition758
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact762 : TopologyByExample.DSpace (sp18) :=
  propLogic19 _ _ fact683 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact763 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic15 _ _ fact684 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact764 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic15 _ _ fact685 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact765 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic15 _ _ fact686 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact766 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic15 _ _ fact687 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact767 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic15 _ _ fact688 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact768 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic15 _ _ fact689 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact769 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic19 _ _ fact690 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact770 : CompactSpace (sp18) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact771 : LocallyCompactSpace (sp18) :=
  propLogic19 _ _ fact692 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact772 : PrespectralSpace (sp18) :=
  propLogic19 _ _ fact693 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact773 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic19 _ _ fact694 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact774 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic15 _ _ fact695 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact775 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1614 : Nonempty (sp38) := condition758
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact776 : ¬(Finite (sp18)) :=
  propLogic15 _ _ fact697 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact777 : Countable (sp18) :=
  propLogic19 _ _ fact698 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact778 : FirstCountableTopology (sp18) :=
  propLogic19 _ _ fact699 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact779 : SecondCountableTopology (sp18) :=
  propLogic19 _ _ fact700 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact780 : ¬(BaireSpace (sp18)) :=
  propLogic15 _ _ fact701 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact781 : T0Space (sp18) :=
  propLogic19 _ _ fact702 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact782 : TopologyByExample.TDSpace (sp44) :=
  propLogic19 _ _ fact703 («conditional_rule.open-extension-t-d» (X := (sp65)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition783 : Nonempty (sp65) := by
  have h1632 : Nonempty TopologyByExample.KhalimskyLine := condition517
  let : Nonempty TopologyByExample.KhalimskyLine := h1632
  have h1631 : Nonempty (sp65) := inferInstance
  exact h1631
private theorem fact784 : ¬(T1Space (sp44)) :=
  have _h1633 : Nonempty (sp65) := condition783
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp65)))
private theorem fact785 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1636 : Nonempty (sp65) := condition783
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp65)))
private theorem fact786 : ¬(T2Space (sp44)) :=
  have _h1639 : Nonempty (sp65) := condition783
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp65)))
private theorem fact787 : TopologyByExample.DSpace (sp44) :=
  propLogic19 _ _ fact707 («conditional_rule.open-extension-d-space» (X := (sp65)))
private theorem fact788 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic15 _ _ fact708 («conditional_rule.open-extension-well-filtered» (X := (sp65)))
private theorem fact789 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic15 _ _ fact709 («conditional_rule.open-extension-sober» (X := (sp65)))
private theorem fact790 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic15 _ _ fact710 («conditional_rule.open-extension-alexandrov» (X := (sp65)))
private theorem fact791 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic15 _ _ fact711 («conditional_rule.open-extension-scott» (X := (sp65)))
private theorem fact792 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic15 _ _ fact712 («conditional_rule.open-extension-b-space» (X := (sp65)))
private theorem fact793 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic15 _ _ fact713 («conditional_rule.open-extension-c-space» (X := (sp65)))
private theorem fact794 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic19 _ _ fact714 («conditional_rule.open-extension-core-compact» (X := (sp65)))
private theorem fact795 : CompactSpace (sp44) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp65)))
private theorem fact796 : LocallyCompactSpace (sp44) :=
  propLogic19 _ _ fact716 («conditional_rule.open-extension-locally-compact» (X := (sp65)))
private theorem fact797 : PrespectralSpace (sp44) :=
  propLogic19 _ _ fact717 («conditional_rule.open-extension-compact-open-basis» (X := (sp65)))
private theorem fact798 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic19 _ _ fact718 («conditional_rule.open-extension-coherent» (X := (sp65)))
private theorem fact799 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic15 _ _ fact719 («conditional_rule.open-extension-noetherian» (X := (sp65)))
private theorem fact800 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1668 : Nonempty (sp65) := condition783
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact801 : ¬(Finite (sp44)) :=
  propLogic15 _ _ fact721 («conditional_rule.open-extension-finite» (X := (sp65)))
private theorem fact802 : Countable (sp44) :=
  propLogic19 _ _ fact722 («conditional_rule.open-extension-countable» (X := (sp65)))
private theorem fact803 : FirstCountableTopology (sp44) :=
  propLogic19 _ _ fact723 («conditional_rule.open-extension-first-countable» (X := (sp65)))
private theorem fact804 : SecondCountableTopology (sp44) :=
  propLogic19 _ _ fact724 («conditional_rule.open-extension-second-countable» (X := (sp65)))
private theorem fact805 : ¬(BaireSpace (sp44)) :=
  propLogic15 _ _ fact725 («conditional_rule.open-extension-baire» (X := (sp65)))
private theorem fact806 : T0Space (sp44) :=
  propLogic19 _ _ fact726 («conditional_rule.open-extension-t0» (X := (sp65)))
private theorem fact807 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic15 _ _ fact727 («conditional_rule.open-extension-t-d» (X := (sp28)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition808 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1686 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1686
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition809 : Nonempty (sp28) := by
  have h1687 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  let : Nonempty TopologyByExample.NatTopScottSpace := h1687
  have h1685 : Nonempty (sp28) := inferInstance
  exact h1685
private theorem fact810 : ¬(T1Space (sp9)) :=
  have _h1688 : Nonempty (sp28) := condition809
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp28)))
private theorem fact811 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h1691 : Nonempty (sp28) := condition809
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp28)))
private theorem fact812 : ¬(T2Space (sp9)) :=
  have _h1694 : Nonempty (sp28) := condition809
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp28)))
private theorem fact813 : ¬(TopologyByExample.DSpace (sp9)) :=
  propLogic15 _ _ fact731 («conditional_rule.open-extension-d-space» (X := (sp28)))
private theorem fact814 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic15 _ _ fact732 («conditional_rule.open-extension-well-filtered» (X := (sp28)))
private theorem fact815 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic15 _ _ fact733 («conditional_rule.open-extension-sober» (X := (sp28)))
private theorem fact816 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic15 _ _ fact734 («conditional_rule.open-extension-alexandrov» (X := (sp28)))
private theorem fact817 : TopologyByExample.ScottTopologySpace (sp9) :=
  propLogic19 _ _ fact735 («conditional_rule.open-extension-scott» (X := (sp28)))
private theorem fact818 : TopologyByExample.BSpace (sp9) :=
  propLogic19 _ _ fact737 («conditional_rule.open-extension-b-space» (X := (sp28)))
private theorem fact819 : TopologyByExample.CSpace (sp9) :=
  propLogic19 _ _ fact739 («conditional_rule.open-extension-c-space» (X := (sp28)))
private theorem fact820 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic19 _ _ fact740 («conditional_rule.open-extension-core-compact» (X := (sp28)))
private theorem fact821 : CompactSpace (sp9) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp28)))
private theorem fact822 : LocallyCompactSpace (sp9) :=
  propLogic19 _ _ fact742 («conditional_rule.open-extension-locally-compact» (X := (sp28)))
private theorem fact823 : PrespectralSpace (sp9) :=
  propLogic19 _ _ fact743 («conditional_rule.open-extension-compact-open-basis» (X := (sp28)))
private theorem fact824 : TopologyByExample.CoherentSpace (sp9) :=
  propLogic19 _ _ fact745 («conditional_rule.open-extension-coherent» (X := (sp28)))
private theorem fact825 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic15 _ _ fact746 («conditional_rule.open-extension-noetherian» (X := (sp28)))
private theorem fact826 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h1723 : Nonempty (sp28) := condition809
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp28)))
private theorem fact827 : ¬(Finite (sp9)) :=
  propLogic15 _ _ fact748 («conditional_rule.open-extension-finite» (X := (sp28)))
private theorem fact828 : Countable (sp9) :=
  propLogic19 _ _ fact750 («conditional_rule.open-extension-countable» (X := (sp28)))
private theorem fact829 : FirstCountableTopology (sp9) :=
  propLogic19 _ _ fact751 («conditional_rule.open-extension-first-countable» (X := (sp28)))
private theorem fact830 : SecondCountableTopology (sp9) :=
  propLogic19 _ _ fact752 («conditional_rule.open-extension-second-countable» (X := (sp28)))
private theorem fact831 : ¬(BaireSpace (sp9)) :=
  propLogic15 _ _ fact753 («conditional_rule.open-extension-baire» (X := (sp28)))
private theorem fact832 : T0Space (sp9) :=
  propLogic19 _ _ fact754 («conditional_rule.open-extension-t0» (X := (sp28)))
private theorem fact833 : TopologyByExample.TDSpace (sp31) :=
  propLogic19 _ _ fact755 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition834 : Nonempty (sp57) := by
  have h1741 : Nonempty TopologyByExample.KhalimskyLine := condition517
  let : Nonempty TopologyByExample.KhalimskyLine := h1741
  have h1740 : Nonempty (sp57) := inferInstance
  exact h1740
private theorem fact835 : ¬(T1Space (sp31)) :=
  have _h1742 : Nonempty (sp57) := condition834
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h1745 : Nonempty (sp57) := condition834
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact837 : ¬(T2Space (sp31)) :=
  have _h1748 : Nonempty (sp57) := condition834
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact838 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic15 _ _ Shared00.fact903 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact839 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic15 _ _ Shared00.fact938 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact840 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic15 _ _ Shared00.fact926 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact841 : AlexandrovDiscrete (sp31) :=
  propLogic19 _ _ fact756 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact842 : TopologyByExample.ScottTopologySpace (sp31) :=
  propLogic19 _ _ Shared00.fact920 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact843 : TopologyByExample.BSpace (sp31) :=
  propLogic19 _ _ fact736 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact844 : TopologyByExample.CSpace (sp31) :=
  propLogic19 _ _ fact738 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact845 : TopologyByExample.CoreCompactSpace (sp31) :=
  propLogic19 _ _ Shared00.fact902 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact846 : CompactSpace (sp31) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact847 : LocallyCompactSpace (sp31) :=
  propLogic19 _ _ Shared00.fact914 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact848 : PrespectralSpace (sp31) :=
  propLogic19 _ _ Shared00.fact901 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact849 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic19 _ _ fact744 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact850 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic15 _ _ Shared00.fact915 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact851 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h1777 : Nonempty (sp57) := condition834
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact852 : ¬(Finite (sp31)) :=
  propLogic15 _ _ Shared00.fact905 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact853 : Countable (sp31) :=
  propLogic19 _ _ fact749 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact854 : FirstCountableTopology (sp31) :=
  propLogic19 _ _ Shared00.fact907 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact855 : SecondCountableTopology (sp31) :=
  propLogic19 _ _ Shared00.fact923 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact856 : ¬(BaireSpace (sp31)) :=
  propLogic15 _ _ Shared00.fact897 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact857 : T0Space (sp31) :=
  propLogic19 _ _ Shared00.fact927 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact858 : TopologyByExample.TDSpace (sp5) :=
  propLogic19 _ _ fact31 («conditional_rule.closed-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition859 : Nonempty (sp67) := by
  have h1795 : Nonempty (sp67) := inferInstance
  exact h1795
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition860 : Nonempty (sp23) := by
  have h1796 : Nonempty (sp67) := condition859
  let : Nonempty (sp67) := h1796
  have h1794 : Nonempty (sp23) := inferInstance
  exact h1794
private theorem fact861 : ¬(T1Space (sp5)) :=
  have _h1797 : Nonempty (sp23) := condition860
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp23)))
private theorem fact862 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1800 : Nonempty (sp23) := condition860
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp23)))
private theorem fact863 : ¬(T2Space (sp5)) :=
  have _h1803 : Nonempty (sp23) := condition860
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp23)))
private theorem fact864 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic15 _ _ fact41 («conditional_rule.closed-extension-d-space» (X := (sp23)))
private theorem fact865 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic15 _ _ fact43 («conditional_rule.closed-extension-well-filtered» (X := (sp23)))
private theorem fact866 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic15 _ _ fact45 («conditional_rule.closed-extension-sober» (X := (sp23)))
private theorem fact867 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic12 _ _ fact48 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp23)))
private theorem fact868 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic24 _ _ _ fact50 («conditional_rule.closed-extension-scott» (X := (sp23)))
private theorem fact869 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic15 _ _ fact61 («conditional_rule.closed-extension-b-space» (X := (sp23)))
private theorem fact870 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic15 _ _ fact63 («conditional_rule.closed-extension-c-space» (X := (sp23)))
private theorem fact871 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic19 _ _ fact71 («conditional_rule.closed-extension-core-compact» (X := (sp23)))
private theorem fact872 : ¬(CompactSpace (sp5)) :=
  propLogic15 _ _ fact73 («conditional_rule.closed-extension-compact» (X := (sp23)))
private theorem fact873 : LocallyCompactSpace (sp5) :=
  propLogic19 _ _ fact75 («conditional_rule.closed-extension-locally-compact» (X := (sp23)))
private theorem fact874 : ¬(PrespectralSpace (sp5)) :=
  propLogic15 _ _ fact76 («conditional_rule.closed-extension-compact-open-basis» (X := (sp23)))
private theorem fact875 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic15 _ _ fact78 («conditional_rule.closed-extension-coherent» (X := (sp23)))
private theorem fact876 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic15 _ _ fact83 («conditional_rule.closed-extension-noetherian» (X := (sp23)))
private theorem fact877 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1832 : Nonempty (sp23) := condition860
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact878 : ¬(Finite (sp5)) :=
  propLogic15 _ _ fact87 («conditional_rule.closed-extension-finite» (X := (sp23)))
private theorem fact879 : ¬(Countable (sp5)) :=
  propLogic15 _ _ fact92 («conditional_rule.closed-extension-countable» (X := (sp23)))
private theorem fact880 : ¬(FirstCountableTopology (sp5)) :=
  propLogic15 _ _ fact97 («conditional_rule.closed-extension-first-countable» (X := (sp23)))
private theorem fact881 : ¬(SecondCountableTopology (sp5)) :=
  propLogic15 _ _ fact100 («conditional_rule.closed-extension-second-countable» (X := (sp23)))
private theorem fact882 : BaireSpace (sp5) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp23)))
private theorem fact883 : T0Space (sp5) :=
  propLogic19 _ _ fact106 («conditional_rule.closed-extension-t0» (X := (sp23)))
private theorem fact884 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic15 _ _ fact107 («conditional_rule.closed-extension-t-d» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition885 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1850 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1850
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition886 : Nonempty (sp20) := by
  have h1851 : Nonempty TopologyByExample.SpecRealSpace := condition885
  let : Nonempty TopologyByExample.SpecRealSpace := h1851
  have h1849 : Nonempty (sp20) := inferInstance
  exact h1849
private theorem fact887 : ¬(T1Space (sp4)) :=
  have _h1852 : Nonempty (sp20) := condition886
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp20)))
private theorem fact888 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h1855 : Nonempty (sp20) := condition886
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp20)))
private theorem fact889 : ¬(T2Space (sp4)) :=
  have _h1858 : Nonempty (sp20) := condition886
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp20)))
private theorem fact890 : TopologyByExample.DSpace (sp4) :=
  propLogic19 _ _ fact115 («conditional_rule.closed-extension-d-space» (X := (sp20)))
private theorem fact891 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic15 _ _ fact117 («conditional_rule.closed-extension-well-filtered» (X := (sp20)))
private theorem fact892 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic15 _ _ fact119 («conditional_rule.closed-extension-sober» (X := (sp20)))
private theorem fact893 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic12 _ _ fact121 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp20)))
private theorem fact894 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic24 _ _ _ fact123 («conditional_rule.closed-extension-scott» (X := (sp20)))
private theorem fact895 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic15 _ _ fact125 («conditional_rule.closed-extension-b-space» (X := (sp20)))
private theorem fact896 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic15 _ _ fact127 («conditional_rule.closed-extension-c-space» (X := (sp20)))
private theorem fact897 : TopologyByExample.CoreCompactSpace (sp4) :=
  propLogic19 _ _ fact129 («conditional_rule.closed-extension-core-compact» (X := (sp20)))
private theorem fact898 : ¬(CompactSpace (sp4)) :=
  propLogic15 _ _ fact131 («conditional_rule.closed-extension-compact» (X := (sp20)))
private theorem fact899 : LocallyCompactSpace (sp4) :=
  propLogic19 _ _ fact133 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
private theorem fact900 : ¬(PrespectralSpace (sp4)) :=
  propLogic15 _ _ fact135 («conditional_rule.closed-extension-compact-open-basis» (X := (sp20)))
private theorem fact901 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic15 _ _ fact137 («conditional_rule.closed-extension-coherent» (X := (sp20)))
private theorem fact902 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic15 _ _ fact139 («conditional_rule.closed-extension-noetherian» (X := (sp20)))
private theorem fact903 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h1887 : Nonempty (sp20) := condition886
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp20)))
private theorem fact904 : ¬(Finite (sp4)) :=
  propLogic15 _ _ fact143 («conditional_rule.closed-extension-finite» (X := (sp20)))
private theorem fact905 : ¬(Countable (sp4)) :=
  propLogic15 _ _ fact145 («conditional_rule.closed-extension-countable» (X := (sp20)))
private theorem fact906 : ¬(FirstCountableTopology (sp4)) :=
  propLogic15 _ _ fact147 («conditional_rule.closed-extension-first-countable» (X := (sp20)))
private theorem fact907 : ¬(SecondCountableTopology (sp4)) :=
  propLogic15 _ _ fact149 («conditional_rule.closed-extension-second-countable» (X := (sp20)))
private theorem fact908 : BaireSpace (sp4) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp20)))
private theorem fact909 : T0Space (sp4) :=
  propLogic19 _ _ fact153 («conditional_rule.closed-extension-t0» (X := (sp20)))
private theorem fact910 : ¬(TopologyByExample.TDSpace (sp52)) :=
  have _h1902 : Nonempty (sp68) := condition32
  have _h1903 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic20 _ _ _ Shared03.fact712 («conditional_rule.product-t-d» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact911 : ¬(T1Space (sp52)) :=
  have _h1906 : Nonempty (sp68) := condition32
  have _h1907 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic20 _ _ _ Shared03.fact811 («conditional_rule.product-t1» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact912 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1910 : Nonempty (sp68) := condition32
  have _h1911 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic45 _ _ _ Shared01.fact258 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact913 : ¬(T2Space (sp52)) :=
  have _h1914 : Nonempty (sp68) := condition32
  have _h1915 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic13 _ _ _ Shared01.fact262 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact914 : TopologyByExample.DSpace (sp52) :=
  propLogic17 _ _ _ Shared01.fact255 Shared03.fact734 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact915 : TopologyByExample.SoberSpace (sp52) :=
  propLogic17 _ _ _ Shared01.fact260 Shared03.fact725 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact916 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic4 _ _ fact915 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp52)))
private theorem fact917 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h1924 : Nonempty (sp68) := condition32
  have _h1925 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic13 _ _ _ Shared01.fact239 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact918 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h1928 : Nonempty (sp68) := condition32
  have _h1929 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic23 _ _ _ _ _ Shared01.fact259 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact919 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h1932 : Nonempty (sp68) := condition32
  have _h1933 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic13 _ _ _ Shared01.fact238 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact920 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h1936 : Nonempty (sp68) := condition32
  have _h1937 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic13 _ _ _ Shared01.fact244 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact921 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic17 _ _ _ Shared01.fact252 Shared03.fact694 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact922 : ¬(CompactSpace (sp52)) :=
  have _h1942 : Nonempty (sp68) := condition32
  have _h1943 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic13 _ _ _ Shared01.fact248 («conditional_rule.product-compact» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact923 : LocallyCompactSpace (sp52) :=
  propLogic17 _ _ _ Shared01.fact251 Shared03.fact693 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact924 : ¬(PrespectralSpace (sp52)) :=
  have _h1948 : Nonempty (sp68) := condition32
  have _h1949 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic13 _ _ _ Shared01.fact237 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact925 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h1952 : Nonempty (sp68) := condition32
  have _h1953 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic52 _ _ _ _ _ Shared01.fact245 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact926 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1956 : Nonempty (sp68) := condition32
  have _h1957 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic13 _ _ _ Shared01.fact256 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact927 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1960 : Nonempty (sp68) := condition32
  have _h1961 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic13 _ _ _ Shared01.fact263 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact928 : ¬(Finite (sp52)) :=
  have _h1964 : Nonempty (sp68) := condition32
  have _h1965 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic13 _ _ _ Shared01.fact257 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact929 : ¬(Countable (sp52)) :=
  have _h1968 : Nonempty (sp68) := condition32
  have _h1969 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic13 _ _ _ Shared01.fact254 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact930 : ¬(FirstCountableTopology (sp52)) :=
  have _h1972 : Nonempty (sp68) := condition32
  propLogic21 _ _ Shared03.fact675 («conditional_rule.product-first-countable-second-factor» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact931 : ¬(SecondCountableTopology (sp52)) :=
  have _h1975 : Nonempty (sp68) := condition32
  propLogic21 _ _ Shared03.fact707 («conditional_rule.product-second-countable-second-factor» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact932 : BaireSpace (sp52) :=
  have _h1978 : Nonempty (sp68) := condition32
  have _h1979 : Nonempty TopologyByExample.SpecRealSpace := condition885
  propLogic46 _ _ _ _ _ _ _ Shared01.fact241 Shared03.fact693 Shared03.fact726 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact933 : T0Space (sp52) :=
  propLogic17 _ _ _ Shared01.fact261 Shared03.fact714 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact934 : TopologyByExample.TDSpace (sp45) :=
  propLogic17 _ _ _ fact29 Shared02.fact650 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition935 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1987 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1987
private theorem fact936 : ¬(T1Space (sp45)) :=
  have _h1986 : Nonempty (sp67) := condition859
  have _h1988 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic20 _ _ _ Shared01.fact544 («conditional_rule.product-t1» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact937 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1991 : Nonempty (sp67) := condition859
  have _h1992 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic90 _ _ _ Shared00.fact296 («conditional_rule.product-kc-space-factors» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : ¬(T2Space (sp45)) :=
  have _h1995 : Nonempty (sp67) := condition859
  have _h1996 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic20 _ _ _ Shared00.fact303 («conditional_rule.product-t2» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact939 : TopologyByExample.DSpace (sp67) :=
  propLogic3 _ _ fact28 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp67)))
private theorem fact940 : TopologyByExample.DSpace (sp45) :=
  propLogic17 _ _ _ fact939 Shared02.fact623 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact941 : TopologyByExample.SoberSpace (sp67) :=
  propLogic68 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact942 : TopologyByExample.SoberSpace (sp45) :=
  propLogic17 _ _ _ fact941 Shared02.fact624 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact943 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic4 _ _ fact942 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp45)))
private theorem fact944 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h2009 : Nonempty (sp67) := condition859
  have _h2010 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ fact47 («conditional_rule.product-alexandrov» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact945 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h2013 : Nonempty (sp67) := condition859
  have _h2014 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic23 _ _ _ _ _ fact49 («conditional_rule.product-scott-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact946 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h2017 : Nonempty (sp67) := condition859
  have _h2018 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ fact60 («conditional_rule.product-b-space» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact947 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h2021 : Nonempty (sp67) := condition859
  have _h2022 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ fact62 («conditional_rule.product-c-space» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact948 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic17 _ _ _ fact69 Shared03.fact1010 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact949 : CompactSpace (sp45) :=
  propLogic17 _ _ _ fact66 Shared02.fact630 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact950 : LocallyCompactSpace (sp45) :=
  propLogic17 _ _ _ fact68 Shared03.fact1009 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact951 : ¬(PrespectralSpace (sp45)) :=
  have _h2031 : Nonempty (sp67) := condition859
  have _h2032 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ fact59 («conditional_rule.product-compact-open-basis» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact952 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h2035 : Nonempty (sp67) := condition859
  have _h2036 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic72 _ _ _ _ _ Shared03.fact999 («conditional_rule.product-coherent-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact953 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h2039 : Nonempty (sp67) := condition859
  have _h2040 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ fact82 («conditional_rule.product-noetherian» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact954 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h2043 : Nonempty (sp67) := condition859
  have _h2044 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ fact58 («conditional_rule.product-zero-dimensional» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact955 : ¬(Finite (sp45)) :=
  have _h2047 : Nonempty (sp67) := condition859
  have _h2048 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ fact86 («conditional_rule.product-finite» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact956 : ¬(Countable (sp45)) :=
  have _h2051 : Nonempty (sp67) := condition859
  have _h2052 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ fact91 («conditional_rule.product-countable» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact957 : ¬(FirstCountableTopology (sp45)) :=
  have _h2055 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic21 _ _ fact96 («conditional_rule.product-first-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact958 : ¬(SecondCountableTopology (sp45)) :=
  have _h2058 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic21 _ _ fact99 («conditional_rule.product-second-countable-first-factor» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact959 : RegularSpace TopologyByExample.OpenLongRay :=
  propLogic17 _ _ _ fact26 fact64 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.OpenLongRay)))
private theorem fact960 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic17 _ _ _ fact959 fact64 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact961 : BaireSpace (sp67) :=
  propLogic63 _ _ fact960 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact962 : BaireSpace (sp45) :=
  have _h2067 : Nonempty (sp67) := condition859
  have _h2068 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic46 _ _ _ _ _ _ _ fact961 Shared03.fact1009 Shared02.fact625 («conditional_rule.product-baire-transfers» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact963 : T0Space (sp45) :=
  propLogic17 _ _ _ fact104 Shared03.fact1037 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp67)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact964 : TopologyByExample.TDSpace (sp56) :=
  propLogic19 _ _ fact29 («conditional_rule.open-extension-t-d» (X := (sp67)))
private theorem fact965 : ¬(T1Space (sp56)) :=
  have _h2075 : Nonempty (sp67) := condition859
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact966 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2078 : Nonempty (sp67) := condition859
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact967 : ¬(T2Space (sp56)) :=
  have _h2081 : Nonempty (sp67) := condition859
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact968 : TopologyByExample.DSpace (sp56) :=
  propLogic19 _ _ fact939 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact969 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic70 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact970 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic19 _ _ fact969 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact971 : TopologyByExample.SoberSpace (sp56) :=
  propLogic19 _ _ fact941 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact972 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic15 _ _ fact47 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact973 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic15 _ _ fact49 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact974 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic15 _ _ fact60 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact975 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic15 _ _ fact62 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact976 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic19 _ _ fact69 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact977 : CompactSpace (sp56) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact978 : LocallyCompactSpace (sp56) :=
  propLogic19 _ _ fact68 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact979 : ¬(PrespectralSpace (sp56)) :=
  propLogic15 _ _ fact59 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact980 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic64 _ _ _ _ _ _ _ _ _ _ fact26 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact981 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic19 _ _ fact980 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact982 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic15 _ _ fact82 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact983 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2114 : Nonempty (sp67) := condition859
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact984 : ¬(Finite (sp56)) :=
  propLogic15 _ _ fact86 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact985 : ¬(Countable (sp56)) :=
  propLogic15 _ _ fact91 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact986 : ¬(FirstCountableTopology (sp56)) :=
  propLogic15 _ _ fact96 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact987 : ¬(SecondCountableTopology (sp56)) :=
  propLogic15 _ _ fact99 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact988 : BaireSpace (sp56) :=
  propLogic19 _ _ fact961 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact989 : T0Space (sp56) :=
  propLogic19 _ _ fact104 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact990 : T2Space (sp67) :=
  propLogic107 _ _ _ fact26 fact64 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact991 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic15 _ _ Shared02.fact1033 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact992 : ¬(T1Space (sp7)) :=
  have _h2133 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition248
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact993 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2136 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition248
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact994 : ¬(T2Space (sp7)) :=
  have _h2139 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition248
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact995 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic15 _ _ Shared02.fact1021 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact996 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic15 _ _ Shared02.fact1037 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact997 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic15 _ _ Shared02.fact1031 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact998 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic12 _ _ Shared02.fact1007 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact999 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic24 _ _ _ Shared02.fact1028 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1000 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic15 _ _ Shared02.fact1008 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1001 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic15 _ _ Shared02.fact1012 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1002 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic19 _ _ Shared02.fact1018 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1003 : ¬(CompactSpace (sp7)) :=
  propLogic15 _ _ Shared02.fact1015 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1004 : LocallyCompactSpace (sp7) :=
  propLogic19 _ _ Shared02.fact1026 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1005 : ¬(PrespectralSpace (sp7)) :=
  propLogic15 _ _ Shared02.fact1016 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1006 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic15 _ _ Shared02.fact1014 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1007 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic15 _ _ Shared02.fact1027 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1008 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2168 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition248
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1009 : ¬(Finite (sp7)) :=
  propLogic15 _ _ Shared02.fact1022 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1010 : ¬(Countable (sp7)) :=
  propLogic15 _ _ Shared02.fact1019 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1011 : FirstCountableTopology (sp7) :=
  propLogic19 _ _ Shared02.fact1024 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1012 : ¬(SecondCountableTopology (sp7)) :=
  propLogic15 _ _ Shared02.fact1029 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1013 : BaireSpace (sp7) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1014 : T0Space (sp7) :=
  propLogic19 _ _ Shared02.fact1035 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1015 : TopologyByExample.TDSpace (sp17) :=
  propLogic19 _ _ fact222 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1016 : Nonempty (sp39) := by
  have h2186 : Nonempty TopologyByExample.LongRay := condition247
  let : Nonempty TopologyByExample.LongRay := h2186
  have h2185 : Nonempty (sp39) := inferInstance
  exact h2185
private theorem fact1017 : ¬(T1Space (sp17)) :=
  have _h2187 : Nonempty (sp39) := condition1016
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1018 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h2190 : Nonempty (sp39) := condition1016
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1019 : ¬(T2Space (sp17)) :=
  have _h2193 : Nonempty (sp39) := condition1016
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1020 : TopologyByExample.DSpace (sp17) :=
  propLogic19 _ _ fact226 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1021 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic15 _ _ fact227 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1022 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic15 _ _ fact228 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1023 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic12 _ _ fact229 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1024 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic24 _ _ _ fact230 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1025 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic15 _ _ fact231 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1026 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic15 _ _ fact232 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1027 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic19 _ _ fact233 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1028 : ¬(CompactSpace (sp17)) :=
  propLogic15 _ _ fact234 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1029 : LocallyCompactSpace (sp17) :=
  propLogic19 _ _ fact235 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1030 : ¬(PrespectralSpace (sp17)) :=
  propLogic15 _ _ fact236 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1031 : ¬(TopologyByExample.CoherentSpace (sp17)) :=
  propLogic15 _ _ fact237 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1032 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic15 _ _ fact238 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1033 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h2222 : Nonempty (sp39) := condition1016
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1034 : ¬(Finite (sp17)) :=
  propLogic15 _ _ fact240 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1035 : ¬(Countable (sp17)) :=
  propLogic15 _ _ fact241 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1036 : FirstCountableTopology (sp17) :=
  propLogic19 _ _ fact242 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1037 : ¬(SecondCountableTopology (sp17)) :=
  propLogic15 _ _ fact243 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1038 : BaireSpace (sp17) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1039 : T0Space (sp17) :=
  propLogic19 _ _ fact245 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1040 : TopologyByExample.TDSpace (sp53) :=
  propLogic17 _ _ _ Shared02.fact362 Shared02.fact650 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1041 : ¬(T1Space (sp53)) :=
  have _h2239 : Nonempty TopologyByExample.LongRay := condition247
  have _h2240 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic20 _ _ _ Shared01.fact544 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1042 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h2243 : Nonempty TopologyByExample.LongRay := condition247
  have _h2244 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic90 _ _ _ Shared00.fact296 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1043 : ¬(T2Space (sp53)) :=
  have _h2247 : Nonempty TopologyByExample.LongRay := condition247
  have _h2248 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic20 _ _ _ Shared00.fact303 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1044 : TopologyByExample.DSpace (sp53) :=
  propLogic17 _ _ _ Shared02.fact371 Shared02.fact623 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1045 : TopologyByExample.SoberSpace (sp53) :=
  propLogic17 _ _ _ Shared02.fact377 Shared02.fact624 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1046 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic4 _ _ fact1045 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp53)))
private theorem fact1047 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h2257 : Nonempty TopologyByExample.LongRay := condition247
  have _h2258 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ Shared02.fact349 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1048 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h2261 : Nonempty TopologyByExample.LongRay := condition247
  have _h2262 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic23 _ _ _ _ _ Shared02.fact375 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1049 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h2265 : Nonempty TopologyByExample.LongRay := condition247
  have _h2266 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ Shared02.fact356 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1050 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h2269 : Nonempty TopologyByExample.LongRay := condition247
  have _h2270 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ Shared02.fact363 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1051 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic17 _ _ _ Shared02.fact367 Shared03.fact1010 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1052 : ¬(CompactSpace (sp53)) :=
  have _h2275 : Nonempty TopologyByExample.LongRay := condition247
  have _h2276 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ Shared02.fact365 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1053 : LocallyCompactSpace (sp53) :=
  propLogic17 _ _ _ Shared02.fact366 Shared03.fact1009 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1054 : ¬(PrespectralSpace (sp53)) :=
  have _h2281 : Nonempty TopologyByExample.LongRay := condition247
  have _h2282 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ Shared02.fact355 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1055 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h2285 : Nonempty TopologyByExample.LongRay := condition247
  have _h2286 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic72 _ _ _ _ _ Shared03.fact999 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1056 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h2289 : Nonempty TopologyByExample.LongRay := condition247
  have _h2290 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ Shared02.fact374 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1057 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h2293 : Nonempty TopologyByExample.LongRay := condition247
  have _h2294 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ Shared02.fact354 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1058 : ¬(Finite (sp53)) :=
  have _h2297 : Nonempty TopologyByExample.LongRay := condition247
  have _h2298 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ Shared02.fact372 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1059 : ¬(Countable (sp53)) :=
  have _h2301 : Nonempty TopologyByExample.LongRay := condition247
  have _h2302 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic13 _ _ _ Shared02.fact370 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1060 : FirstCountableTopology (sp53) :=
  propLogic17 _ _ _ Shared02.fact373 Shared02.fact640 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1061 : ¬(SecondCountableTopology (sp53)) :=
  have _h2307 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic21 _ _ Shared02.fact376 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1062 : BaireSpace (sp53) :=
  have _h2310 : Nonempty TopologyByExample.LongRay := condition247
  have _h2311 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition935
  propLogic46 _ _ _ _ _ _ _ Shared02.fact361 Shared03.fact1009 Shared02.fact625 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1063 : T0Space (sp53) :=
  propLogic17 _ _ _ Shared02.fact378 Shared03.fact1037 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact1064 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic85 _ _ fact246 («conditional_rule.closed-extension-t-d» (X := (sp8)))
private theorem fact1065 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic85 _ _ fact252 («conditional_rule.closed-extension-d-space» (X := (sp8)))
private theorem fact1066 : ¬(T1Space (sp0)) :=
  propLogic1 _ _ fact1065 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp0)))
private theorem fact1067 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic85 _ _ fact263 («conditional_rule.closed-extension-coherent» (X := (sp8)))
private theorem fact1068 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic1 _ _ fact1067 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (sp0)))
private theorem fact1069 : TopologyByExample.PathPreconnectedSpace (sp0) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp8)))
private theorem fact1070 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp8)) :=
  have _h2330 : Nonempty ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))) := condition248
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))
private theorem fact1071 : ¬(TopologyByExample.ArcConnectedSpace (sp0)) :=
  propLogic21 _ _ fact1070 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp8)))
private theorem fact1072 : ¬(T2Space (sp0)) :=
  propLogic32 _ _ _ fact1069 fact1071 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp0)))
private theorem fact1073 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic85 _ _ fact253 («conditional_rule.closed-extension-well-filtered» (X := (sp8)))
private theorem fact1074 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic85 _ _ fact254 («conditional_rule.closed-extension-sober» (X := (sp8)))
private theorem fact1075 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic21 _ _ fact255 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp8)))
private theorem fact1076 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic98 _ _ _ fact256 («conditional_rule.closed-extension-scott» (X := (sp8)))
private theorem fact1077 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic85 _ _ fact257 («conditional_rule.closed-extension-b-space» (X := (sp8)))
private theorem fact1078 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic85 _ _ fact258 («conditional_rule.closed-extension-c-space» (X := (sp8)))
private theorem fact1079 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic67 _ _ fact259 («conditional_rule.closed-extension-core-compact» (X := (sp8)))
private theorem fact1080 : CompactSpace (sp0) :=
  propLogic67 _ _ fact260 («conditional_rule.closed-extension-compact» (X := (sp8)))
private theorem fact1081 : LocallyCompactSpace (sp0) :=
  propLogic67 _ _ fact261 («conditional_rule.closed-extension-locally-compact» (X := (sp8)))
private theorem fact1082 : ¬(PrespectralSpace (sp0)) :=
  propLogic85 _ _ fact262 («conditional_rule.closed-extension-compact-open-basis» (X := (sp8)))
private theorem fact1083 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic85 _ _ fact264 («conditional_rule.closed-extension-noetherian» (X := (sp8)))
private theorem fact1084 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic32 _ _ _ fact1081 fact1082 (fun _ _ ↦ «conditional_rule.zero-dimensional-locally-compact-implies-compact-open-basis» (X := (sp0)))
private theorem fact1085 : ¬(Finite (sp0)) :=
  propLogic85 _ _ fact266 («conditional_rule.closed-extension-finite» (X := (sp8)))
private theorem fact1086 : ¬(Countable (sp0)) :=
  propLogic85 _ _ fact267 («conditional_rule.closed-extension-countable» (X := (sp8)))
private theorem fact1087 : FirstCountableTopology (sp0) :=
  propLogic67 _ _ fact268 («conditional_rule.closed-extension-first-countable» (X := (sp8)))
private theorem fact1088 : ¬(SecondCountableTopology (sp0)) :=
  propLogic85 _ _ fact269 («conditional_rule.closed-extension-second-countable» (X := (sp8)))
private theorem fact1089 : BaireSpace (sp0) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp8)))
private theorem fact1090 : T0Space (sp0) :=
  propLogic67 _ _ fact271 («conditional_rule.closed-extension-t0» (X := (sp8)))
private theorem fact1091 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic15 _ _ fact272 («conditional_rule.closed-extension-t-d» (X := (sp61)))
private theorem fact1092 : ¬(T1Space (sp35)) :=
  have _h2373 : Nonempty (sp61) := condition369
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp61)))
private theorem fact1093 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h2376 : Nonempty (sp61) := condition369
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp61)))
private theorem fact1094 : ¬(T2Space (sp35)) :=
  have _h2379 : Nonempty (sp61) := condition369
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp61)))
private theorem fact1095 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic15 _ _ fact276 («conditional_rule.closed-extension-d-space» (X := (sp61)))
private theorem fact1096 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic15 _ _ fact277 («conditional_rule.closed-extension-well-filtered» (X := (sp61)))
private theorem fact1097 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic15 _ _ fact278 («conditional_rule.closed-extension-sober» (X := (sp61)))
private theorem fact1098 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic12 _ _ fact279 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp61)))
private theorem fact1099 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic24 _ _ _ fact280 («conditional_rule.closed-extension-scott» (X := (sp61)))
private theorem fact1100 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic15 _ _ fact281 («conditional_rule.closed-extension-b-space» (X := (sp61)))
private theorem fact1101 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic15 _ _ fact282 («conditional_rule.closed-extension-c-space» (X := (sp61)))
private theorem fact1102 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic19 _ _ fact283 («conditional_rule.closed-extension-core-compact» (X := (sp61)))
private theorem fact1103 : ¬(CompactSpace (sp35)) :=
  propLogic15 _ _ fact284 («conditional_rule.closed-extension-compact» (X := (sp61)))
private theorem fact1104 : LocallyCompactSpace (sp35) :=
  propLogic19 _ _ fact285 («conditional_rule.closed-extension-locally-compact» (X := (sp61)))
private theorem fact1105 : ¬(PrespectralSpace (sp35)) :=
  propLogic15 _ _ fact286 («conditional_rule.closed-extension-compact-open-basis» (X := (sp61)))
private theorem fact1106 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic19 _ _ fact287 («conditional_rule.closed-extension-coherent» (X := (sp61)))
private theorem fact1107 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic15 _ _ fact288 («conditional_rule.closed-extension-noetherian» (X := (sp61)))
private theorem fact1108 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h2408 : Nonempty (sp61) := condition369
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1109 : ¬(Finite (sp35)) :=
  propLogic15 _ _ fact290 («conditional_rule.closed-extension-finite» (X := (sp61)))
private theorem fact1110 : ¬(Countable (sp35)) :=
  propLogic15 _ _ fact291 («conditional_rule.closed-extension-countable» (X := (sp61)))
private theorem fact1111 : FirstCountableTopology (sp35) :=
  propLogic19 _ _ fact292 («conditional_rule.closed-extension-first-countable» (X := (sp61)))
private theorem fact1112 : ¬(SecondCountableTopology (sp35)) :=
  propLogic15 _ _ fact293 («conditional_rule.closed-extension-second-countable» (X := (sp61)))
private theorem fact1113 : BaireSpace (sp35) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp61)))
private theorem fact1114 : T0Space (sp35) :=
  propLogic19 _ _ fact295 («conditional_rule.closed-extension-t0» (X := (sp61)))
private theorem fact1115 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic15 _ _ fact296 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1116 : Nonempty (sp42) := by
  have h2426 : Nonempty TopologyByExample.LongRay := condition247
  let : Nonempty TopologyByExample.LongRay := h2426
  have h2425 : Nonempty (sp42) := inferInstance
  exact h2425
private theorem fact1117 : ¬(T1Space (sp21)) :=
  have _h2427 : Nonempty (sp42) := condition1116
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact1118 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2430 : Nonempty (sp42) := condition1116
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact1119 : ¬(T2Space (sp21)) :=
  have _h2433 : Nonempty (sp42) := condition1116
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact1120 : TopologyByExample.DSpace (sp21) :=
  propLogic19 _ _ fact300 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact1121 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic15 _ _ fact301 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact1122 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic15 _ _ fact302 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact1123 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic12 _ _ fact303 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact1124 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic24 _ _ _ fact304 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact1125 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic15 _ _ fact305 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact1126 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic15 _ _ fact306 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact1127 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic19 _ _ fact307 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact1128 : ¬(CompactSpace (sp21)) :=
  propLogic15 _ _ fact308 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact1129 : LocallyCompactSpace (sp21) :=
  propLogic19 _ _ fact309 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact1130 : ¬(PrespectralSpace (sp21)) :=
  propLogic15 _ _ fact310 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact1131 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic19 _ _ fact311 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact1132 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic15 _ _ fact312 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact1133 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2462 : Nonempty (sp42) := condition1116
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact1134 : ¬(Finite (sp21)) :=
  propLogic15 _ _ fact314 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact1135 : ¬(Countable (sp21)) :=
  propLogic15 _ _ fact315 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact1136 : FirstCountableTopology (sp21) :=
  propLogic19 _ _ fact316 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact1137 : ¬(SecondCountableTopology (sp21)) :=
  propLogic15 _ _ fact317 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact1138 : BaireSpace (sp21) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact1139 : T0Space (sp21) :=
  propLogic19 _ _ fact319 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact1140 : TopologyByExample.TDSpace (sp46) :=
  propLogic19 _ _ fact344 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1141 : ¬(T1Space (sp46)) :=
  have _h2479 : Nonempty (sp66) := condition394
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1142 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h2482 : Nonempty (sp66) := condition394
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1143 : ¬(T2Space (sp46)) :=
  have _h2485 : Nonempty (sp66) := condition394
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1144 : TopologyByExample.DSpace (sp46) :=
  propLogic19 _ _ fact348 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1145 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic15 _ _ fact349 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1146 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic15 _ _ fact350 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1147 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic12 _ _ fact351 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1148 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic24 _ _ _ fact352 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1149 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic15 _ _ fact353 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1150 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic15 _ _ fact354 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1151 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic19 _ _ fact355 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1152 : ¬(CompactSpace (sp46)) :=
  propLogic15 _ _ fact356 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1153 : LocallyCompactSpace (sp46) :=
  propLogic19 _ _ fact357 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1154 : ¬(PrespectralSpace (sp46)) :=
  propLogic15 _ _ fact358 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1155 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic19 _ _ fact359 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1156 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic15 _ _ fact360 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1157 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h2514 : Nonempty (sp66) := condition394
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1158 : ¬(Finite (sp46)) :=
  propLogic15 _ _ fact362 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1159 : ¬(Countable (sp46)) :=
  propLogic15 _ _ fact363 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1160 : FirstCountableTopology (sp46) :=
  propLogic19 _ _ fact364 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1161 : ¬(SecondCountableTopology (sp46)) :=
  propLogic15 _ _ fact365 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1162 : BaireSpace (sp46) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1163 : T0Space (sp46) :=
  propLogic19 _ _ fact367 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1164 : ¬(TopologyByExample.TDSpace (sp58)) :=
  propLogic20 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1165 : ¬(T1Space (sp58)) :=
  propLogic20 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1166 : ¬(TopologyByExample.KCSpace (sp58)) :=
  propLogic20 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1167 : ¬(T2Space (sp58)) :=
  propLogic20 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1168 : TopologyByExample.DSpace (sp58) :=
  propLogic56 _ _ _ Shared02.fact371 Shared03.fact531 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1169 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic56 _ _ _ Shared02.fact379 Shared03.fact533 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1170 : TopologyByExample.SoberSpace (sp58) :=
  propLogic56 _ _ _ Shared02.fact377 Shared03.fact532 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1171 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic13 _ _ _ Shared02.fact349 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1172 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact375 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1173 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact356 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1174 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact363 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1175 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic56 _ _ _ Shared02.fact367 Shared03.fact119 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1176 : ¬(CompactSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact365 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1177 : LocallyCompactSpace (sp58) :=
  propLogic56 _ _ _ Shared02.fact366 Shared03.fact118 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1178 : ¬(PrespectralSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact355 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1179 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic56 _ _ _ Shared02.fact364 Shared02.fact1042 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1180 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact374 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1181 : ¬(ZeroDimensionalSpace (sp58)) :=
  propLogic13 _ _ _ Shared02.fact354 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1182 : ¬(Finite (sp58)) :=
  propLogic13 _ _ _ Shared02.fact372 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1183 : ¬(Countable (sp58)) :=
  propLogic13 _ _ _ Shared02.fact370 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1184 : FirstCountableTopology (sp58) :=
  propLogic56 _ _ _ Shared02.fact373 Shared03.fact558 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1185 : ¬(SecondCountableTopology (sp58)) :=
  propLogic13 _ _ _ Shared02.fact376 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1186 : BaireSpace (sp58) :=
  propLogic56 _ _ _ Shared02.fact361 Shared00.fact273 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1187 : T0Space (sp58) :=
  propLogic56 _ _ _ Shared02.fact378 Shared03.fact167 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1188 : TopologyByExample.TDSpace (sp63) :=
  propLogic67 _ _ Shared02.fact362 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1189 : ¬(T1Space (sp63)) :=
  have _h2579 : Nonempty TopologyByExample.LongRay := condition247
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1190 : ¬(TopologyByExample.KCSpace (sp63)) :=
  have _h2582 : Nonempty TopologyByExample.LongRay := condition247
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1191 : ¬(T2Space (sp63)) :=
  have _h2585 : Nonempty TopologyByExample.LongRay := condition247
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1192 : TopologyByExample.DSpace (sp63) :=
  propLogic67 _ _ Shared02.fact371 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1193 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic67 _ _ Shared02.fact379 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1194 : TopologyByExample.SoberSpace (sp63) :=
  propLogic67 _ _ Shared02.fact377 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1195 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic21 _ _ Shared02.fact349 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1196 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic98 _ _ _ Shared02.fact375 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1197 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic85 _ _ Shared02.fact356 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1198 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic85 _ _ Shared02.fact363 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1199 : TopologyByExample.CoreCompactSpace (sp63) :=
  propLogic67 _ _ Shared02.fact367 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1200 : ¬(CompactSpace (sp63)) :=
  propLogic85 _ _ Shared02.fact365 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1201 : LocallyCompactSpace (sp63) :=
  propLogic67 _ _ Shared02.fact366 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1202 : ¬(PrespectralSpace (sp63)) :=
  propLogic85 _ _ Shared02.fact355 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1203 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic67 _ _ Shared02.fact364 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1204 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic85 _ _ Shared02.fact374 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1205 : ¬(ZeroDimensionalSpace (sp63)) :=
  have _h2614 : Nonempty TopologyByExample.LongRay := condition247
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1206 : ¬(Finite (sp63)) :=
  propLogic85 _ _ Shared02.fact372 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1207 : ¬(Countable (sp63)) :=
  propLogic85 _ _ Shared02.fact370 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1208 : FirstCountableTopology (sp63) :=
  propLogic67 _ _ Shared02.fact373 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1209 : ¬(SecondCountableTopology (sp63)) :=
  propLogic85 _ _ Shared02.fact376 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1210 : BaireSpace (sp63) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1211 : T0Space (sp63) :=
  propLogic67 _ _ Shared02.fact378 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1212 : TopologyByExample.TDSpace (sp64) :=
  propLogic19 _ _ Shared02.fact362 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1213 : ¬(T1Space (sp64)) :=
  have _h2631 : Nonempty TopologyByExample.LongRay := condition247
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1214 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2634 : Nonempty TopologyByExample.LongRay := condition247
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1215 : ¬(T2Space (sp64)) :=
  have _h2637 : Nonempty TopologyByExample.LongRay := condition247
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1216 : TopologyByExample.DSpace (sp64) :=
  propLogic19 _ _ Shared02.fact371 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1217 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic19 _ _ Shared02.fact379 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1218 : TopologyByExample.SoberSpace (sp64) :=
  propLogic19 _ _ Shared02.fact377 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1219 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic15 _ _ Shared02.fact349 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1220 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic15 _ _ Shared02.fact375 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1221 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic15 _ _ Shared02.fact356 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1222 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic15 _ _ Shared02.fact363 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1223 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic19 _ _ Shared02.fact367 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1224 : CompactSpace (sp64) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1225 : LocallyCompactSpace (sp64) :=
  propLogic19 _ _ Shared02.fact366 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1226 : ¬(PrespectralSpace (sp64)) :=
  propLogic15 _ _ Shared02.fact355 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1227 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic19 _ _ Shared02.fact364 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1228 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic15 _ _ Shared02.fact374 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1229 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2666 : Nonempty TopologyByExample.LongRay := condition247
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1230 : ¬(Finite (sp64)) :=
  propLogic15 _ _ Shared02.fact372 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1231 : ¬(Countable (sp64)) :=
  propLogic15 _ _ Shared02.fact370 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1232 : FirstCountableTopology (sp64) :=
  propLogic19 _ _ Shared02.fact373 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1233 : ¬(SecondCountableTopology (sp64)) :=
  propLogic15 _ _ Shared02.fact376 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1234 : BaireSpace (sp64) :=
  propLogic19 _ _ Shared02.fact361 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1235 : T0Space (sp64) :=
  propLogic19 _ _ Shared02.fact378 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1236 : ¬(T1Space (sp25)) :=
  propLogic38 _ _ _ Shared03.fact672 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1237 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic38 _ _ _ Shared03.fact660 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1238 : ¬(T2Space (sp25)) :=
  propLogic38 _ _ _ Shared03.fact673 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1239 : ¬(CompactSpace (sp25)) :=
  propLogic40 _ _ _ Shared01.fact217 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1240 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic40 _ _ _ Shared01.fact236 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1241 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic38 _ _ _ Shared01.fact757 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1242 : ¬(T1Space (sp32)) :=
  propLogic38 _ _ _ Shared01.fact761 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1243 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic38 _ _ _ Shared01.fact750 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1244 : ¬(T2Space (sp32)) :=
  propLogic38 _ _ _ Shared01.fact763 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1245 : TopologyByExample.DSpace (sp32) :=
  propLogic39 _ _ _ Shared01.fact226 Shared01.fact741 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1246 : TopologyByExample.WellFilteredSpace (sp32) :=
  propLogic39 _ _ _ Shared01.fact235 Shared01.fact764 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1247 : TopologyByExample.SoberSpace (sp32) :=
  propLogic39 _ _ _ Shared01.fact221 Shared01.fact756 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1248 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic40 _ _ _ Shared01.fact205 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1249 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic40 _ _ _ Shared01.fact233 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1250 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic40 _ _ _ Shared01.fact211 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1251 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic40 _ _ _ Shared01.fact210 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1252 : ¬(TopologyByExample.CoreCompactSpace (sp32)) :=
  propLogic40 _ _ _ Shared01.fact222 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1253 : ¬(CompactSpace (sp32)) :=
  propLogic40 _ _ _ Shared01.fact217 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1254 : ¬(LocallyCompactSpace (sp32)) :=
  propLogic40 _ _ _ Shared01.fact209 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1255 : ¬(PrespectralSpace (sp32)) :=
  propLogic40 _ _ _ Shared01.fact218 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1256 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic38 _ _ _ Shared01.fact730 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1257 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic40 _ _ _ Shared01.fact231 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1258 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic40 _ _ _ Shared01.fact236 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1259 : ¬(Finite (sp32)) :=
  propLogic40 _ _ _ Shared01.fact228 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1260 : ¬(Countable (sp32)) :=
  propLogic40 _ _ _ Shared01.fact225 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1261 : FirstCountableTopology (sp32) :=
  propLogic39 _ _ _ Shared01.fact230 Shared01.fact747 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1262 : SecondCountableTopology (sp32) :=
  propLogic39 _ _ _ Shared01.fact229 Shared01.fact754 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1263 : BaireSpace (sp32) :=
  propLogic39 _ _ _ Shared01.fact212 Shared01.fact723 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1264 : T0Space (sp32) :=
  propLogic39 _ _ _ Shared01.fact234 Shared01.fact759 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1265 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic15 _ _ fact1241 («conditional_rule.open-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1266 : Nonempty TopologyByExample.Telophase := by
  have h2743 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1267 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2744 : Nonempty TopologyByExample.Telophase := condition1266
  let : Nonempty TopologyByExample.Telophase := h2744
  have h2745 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  let : Nonempty TopologyByExample.NatTopScottSpace := h2745
  have h2742 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2742
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1268 : Nonempty (sp32) := by
  have h2746 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1267
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2746
  have h2741 : Nonempty (sp32) := inferInstance
  exact h2741
private theorem fact1269 : ¬(T1Space (sp14)) :=
  have _h2747 : Nonempty (sp32) := condition1268
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp32)))
private theorem fact1270 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h2750 : Nonempty (sp32) := condition1268
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp32)))
private theorem fact1271 : ¬(T2Space (sp14)) :=
  have _h2753 : Nonempty (sp32) := condition1268
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp32)))
private theorem fact1272 : TopologyByExample.DSpace (sp14) :=
  propLogic19 _ _ fact1245 («conditional_rule.open-extension-d-space» (X := (sp32)))
private theorem fact1273 : TopologyByExample.WellFilteredSpace (sp14) :=
  propLogic19 _ _ fact1246 («conditional_rule.open-extension-well-filtered» (X := (sp32)))
private theorem fact1274 : TopologyByExample.SoberSpace (sp14) :=
  propLogic19 _ _ fact1247 («conditional_rule.open-extension-sober» (X := (sp32)))
private theorem fact1275 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic15 _ _ fact1248 («conditional_rule.open-extension-alexandrov» (X := (sp32)))
private theorem fact1276 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic15 _ _ fact1249 («conditional_rule.open-extension-scott» (X := (sp32)))
private theorem fact1277 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic15 _ _ fact1250 («conditional_rule.open-extension-b-space» (X := (sp32)))
private theorem fact1278 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic15 _ _ fact1251 («conditional_rule.open-extension-c-space» (X := (sp32)))
private theorem fact1279 : ¬(TopologyByExample.CoreCompactSpace (sp14)) :=
  propLogic15 _ _ fact1252 («conditional_rule.open-extension-core-compact» (X := (sp32)))
private theorem fact1280 : CompactSpace (sp14) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp32)))
private theorem fact1281 : ¬(LocallyCompactSpace (sp14)) :=
  propLogic15 _ _ fact1254 («conditional_rule.open-extension-locally-compact» (X := (sp32)))
private theorem fact1282 : ¬(PrespectralSpace (sp14)) :=
  propLogic15 _ _ fact1255 («conditional_rule.open-extension-compact-open-basis» (X := (sp32)))
private theorem fact1283 : ¬(TopologyByExample.CoherentSpace (sp14)) :=
  propLogic15 _ _ fact1256 («conditional_rule.open-extension-coherent» (X := (sp32)))
private theorem fact1284 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic15 _ _ fact1257 («conditional_rule.open-extension-noetherian» (X := (sp32)))
private theorem fact1285 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h2782 : Nonempty (sp32) := condition1268
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1286 : ¬(Finite (sp14)) :=
  propLogic15 _ _ fact1259 («conditional_rule.open-extension-finite» (X := (sp32)))
private theorem fact1287 : ¬(Countable (sp14)) :=
  propLogic15 _ _ fact1260 («conditional_rule.open-extension-countable» (X := (sp32)))
private theorem fact1288 : FirstCountableTopology (sp14) :=
  propLogic19 _ _ fact1261 («conditional_rule.open-extension-first-countable» (X := (sp32)))
private theorem fact1289 : SecondCountableTopology (sp14) :=
  propLogic19 _ _ fact1262 («conditional_rule.open-extension-second-countable» (X := (sp32)))
private theorem fact1290 : BaireSpace (sp14) :=
  propLogic19 _ _ fact1263 («conditional_rule.open-extension-baire» (X := (sp32)))
private theorem fact1291 : T0Space (sp14) :=
  propLogic19 _ _ fact1264 («conditional_rule.open-extension-t0» (X := (sp32)))
private theorem fact1292 : TopologyByExample.TDSpace (sp27) :=
  propLogic19 _ _ fact30 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1293 : Nonempty (sp51) := by
  have h2800 : Nonempty (sp68) := condition32
  let : Nonempty (sp68) := h2800
  have h2801 : Nonempty TopologyByExample.NatUpperSpace := condition33
  let : Nonempty TopologyByExample.NatUpperSpace := h2801
  have h2799 : Nonempty (sp51) := inferInstance
  exact h2799
private theorem fact1294 : ¬(T1Space (sp27)) :=
  have _h2802 : Nonempty (sp51) := condition1293
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1295 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h2805 : Nonempty (sp51) := condition1293
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1296 : ¬(T2Space (sp27)) :=
  have _h2808 : Nonempty (sp51) := condition1293
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1297 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic15 _ _ fact40 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1298 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic15 _ _ fact42 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1299 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic15 _ _ fact44 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1300 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic12 _ _ fact418 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1301 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic24 _ _ _ fact419 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1302 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic15 _ _ fact420 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1303 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic15 _ _ fact421 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1304 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic19 _ _ fact70 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1305 : ¬(CompactSpace (sp27)) :=
  propLogic15 _ _ fact72 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1306 : LocallyCompactSpace (sp27) :=
  propLogic19 _ _ fact74 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1307 : ¬(PrespectralSpace (sp27)) :=
  propLogic15 _ _ fact422 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1308 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic15 _ _ fact77 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1309 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic15 _ _ fact423 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1310 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h2837 : Nonempty (sp51) := condition1293
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1311 : ¬(Finite (sp27)) :=
  propLogic15 _ _ fact425 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1312 : ¬(Countable (sp27)) :=
  propLogic15 _ _ fact426 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1313 : FirstCountableTopology (sp27) :=
  propLogic19 _ _ fact428 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1314 : SecondCountableTopology (sp27) :=
  propLogic19 _ _ fact430 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1315 : BaireSpace (sp27) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1316 : T0Space (sp27) :=
  propLogic19 _ _ fact105 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1317 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic15 _ _ fact431 («conditional_rule.closed-extension-t-d» (X := (sp30)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1318 : Nonempty (sp30) := by
  have h2855 : Nonempty (sp68) := condition32
  let : Nonempty (sp68) := h2855
  have h2854 : Nonempty (sp30) := inferInstance
  exact h2854
private theorem fact1319 : ¬(T1Space (sp11)) :=
  have _h2856 : Nonempty (sp30) := condition1318
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp30)))
private theorem fact1320 : ¬(TopologyByExample.KCSpace (sp11)) :=
  have _h2859 : Nonempty (sp30) := condition1318
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp30)))
private theorem fact1321 : ¬(T2Space (sp11)) :=
  have _h2862 : Nonempty (sp30) := condition1318
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp30)))
private theorem fact1322 : TopologyByExample.DSpace (sp11) :=
  propLogic19 _ _ fact435 («conditional_rule.closed-extension-d-space» (X := (sp30)))
private theorem fact1323 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic15 _ _ fact436 («conditional_rule.closed-extension-well-filtered» (X := (sp30)))
private theorem fact1324 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic15 _ _ fact437 («conditional_rule.closed-extension-sober» (X := (sp30)))
private theorem fact1325 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic12 _ _ fact438 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp30)))
private theorem fact1326 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic24 _ _ _ fact439 («conditional_rule.closed-extension-scott» (X := (sp30)))
private theorem fact1327 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic15 _ _ fact440 («conditional_rule.closed-extension-b-space» (X := (sp30)))
private theorem fact1328 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic15 _ _ fact441 («conditional_rule.closed-extension-c-space» (X := (sp30)))
private theorem fact1329 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic19 _ _ fact442 («conditional_rule.closed-extension-core-compact» (X := (sp30)))
private theorem fact1330 : ¬(CompactSpace (sp11)) :=
  propLogic15 _ _ fact443 («conditional_rule.closed-extension-compact» (X := (sp30)))
private theorem fact1331 : LocallyCompactSpace (sp11) :=
  propLogic19 _ _ fact444 («conditional_rule.closed-extension-locally-compact» (X := (sp30)))
private theorem fact1332 : ¬(PrespectralSpace (sp11)) :=
  propLogic15 _ _ fact445 («conditional_rule.closed-extension-compact-open-basis» (X := (sp30)))
private theorem fact1333 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic15 _ _ fact446 («conditional_rule.closed-extension-coherent» (X := (sp30)))
private theorem fact1334 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic15 _ _ fact447 («conditional_rule.closed-extension-noetherian» (X := (sp30)))
private theorem fact1335 : ¬(ZeroDimensionalSpace (sp11)) :=
  have _h2891 : Nonempty (sp30) := condition1318
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp30)))
private theorem fact1336 : ¬(Finite (sp11)) :=
  propLogic15 _ _ fact449 («conditional_rule.closed-extension-finite» (X := (sp30)))
private theorem fact1337 : ¬(Countable (sp11)) :=
  propLogic15 _ _ fact450 («conditional_rule.closed-extension-countable» (X := (sp30)))
private theorem fact1338 : FirstCountableTopology (sp11) :=
  propLogic19 _ _ fact451 («conditional_rule.closed-extension-first-countable» (X := (sp30)))
private theorem fact1339 : SecondCountableTopology (sp11) :=
  propLogic19 _ _ fact452 («conditional_rule.closed-extension-second-countable» (X := (sp30)))
private theorem fact1340 : BaireSpace (sp11) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp30)))
private theorem fact1341 : T0Space (sp11) :=
  propLogic19 _ _ fact454 («conditional_rule.closed-extension-t0» (X := (sp30)))
private theorem fact1342 : ¬(TopologyByExample.TDSpace (sp49)) :=
  have _h2906 : Nonempty (sp68) := condition32
  have _h2907 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic20 _ _ _ Shared03.fact161 («conditional_rule.product-t-d» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1343 : ¬(T1Space (sp49)) :=
  have _h2910 : Nonempty (sp68) := condition32
  have _h2911 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic20 _ _ _ Shared02.fact1059 («conditional_rule.product-t1» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1344 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2914 : Nonempty (sp68) := condition32
  have _h2915 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic45 _ _ _ Shared01.fact258 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1345 : ¬(T2Space (sp49)) :=
  have _h2918 : Nonempty (sp68) := condition32
  have _h2919 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic13 _ _ _ Shared01.fact262 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1346 : TopologyByExample.DSpace (sp49) :=
  propLogic17 _ _ _ Shared01.fact255 Shared03.fact531 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1347 : TopologyByExample.SoberSpace (sp49) :=
  propLogic17 _ _ _ Shared01.fact260 Shared03.fact532 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1348 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic4 _ _ fact1347 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp49)))
private theorem fact1349 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2928 : Nonempty (sp68) := condition32
  have _h2929 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic13 _ _ _ Shared01.fact239 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1350 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2932 : Nonempty (sp68) := condition32
  have _h2933 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic23 _ _ _ _ _ Shared01.fact259 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1351 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2936 : Nonempty (sp68) := condition32
  have _h2937 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic13 _ _ _ Shared01.fact238 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1352 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2940 : Nonempty (sp68) := condition32
  have _h2941 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic13 _ _ _ Shared01.fact244 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1353 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic17 _ _ _ Shared01.fact252 Shared03.fact119 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1354 : ¬(CompactSpace (sp49)) :=
  have _h2946 : Nonempty (sp68) := condition32
  have _h2947 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic13 _ _ _ Shared01.fact248 («conditional_rule.product-compact» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1355 : LocallyCompactSpace (sp49) :=
  propLogic17 _ _ _ Shared01.fact251 Shared03.fact118 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1356 : ¬(PrespectralSpace (sp49)) :=
  have _h2952 : Nonempty (sp68) := condition32
  have _h2953 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic13 _ _ _ Shared01.fact237 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1357 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h2956 : Nonempty (sp68) := condition32
  have _h2957 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic52 _ _ _ _ _ Shared01.fact245 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1358 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h2960 : Nonempty (sp68) := condition32
  have _h2961 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic13 _ _ _ Shared01.fact256 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1359 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2964 : Nonempty (sp68) := condition32
  have _h2965 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic13 _ _ _ Shared01.fact263 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1360 : ¬(Finite (sp49)) :=
  have _h2968 : Nonempty (sp68) := condition32
  have _h2969 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic13 _ _ _ Shared01.fact257 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1361 : ¬(Countable (sp49)) :=
  have _h2972 : Nonempty (sp68) := condition32
  have _h2973 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic13 _ _ _ Shared01.fact254 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1362 : FirstCountableTopology (sp49) :=
  propLogic17 _ _ _ fact427 Shared03.fact558 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1363 : SecondCountableTopology (sp49) :=
  propLogic17 _ _ _ fact429 Shared03.fact557 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1364 : BaireSpace (sp49) :=
  have _h2980 : Nonempty (sp68) := condition32
  have _h2981 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  propLogic46 _ _ _ _ _ _ _ Shared01.fact241 Shared03.fact118 Shared03.fact533 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1365 : T0Space (sp49) :=
  propLogic17 _ _ _ Shared01.fact261 Shared03.fact167 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1366 : TopologyByExample.TDSpace (sp54) :=
  propLogic67 _ _ Shared01.fact243 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1367 : ¬(T1Space (sp54)) :=
  have _h2988 : Nonempty (sp68) := condition32
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1368 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2991 : Nonempty (sp68) := condition32
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1369 : ¬(T2Space (sp54)) :=
  have _h2994 : Nonempty (sp68) := condition32
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1370 : TopologyByExample.DSpace (sp54) :=
  propLogic67 _ _ Shared01.fact255 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1371 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic67 _ _ fact5 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1372 : TopologyByExample.SoberSpace (sp54) :=
  propLogic67 _ _ Shared01.fact260 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1373 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic21 _ _ Shared01.fact239 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1374 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic98 _ _ _ Shared01.fact259 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1375 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic85 _ _ Shared01.fact238 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1376 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic85 _ _ Shared01.fact244 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1377 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic67 _ _ Shared01.fact252 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1378 : ¬(CompactSpace (sp54)) :=
  propLogic85 _ _ Shared01.fact248 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1379 : LocallyCompactSpace (sp54) :=
  propLogic67 _ _ Shared01.fact251 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1380 : ¬(PrespectralSpace (sp54)) :=
  propLogic85 _ _ Shared01.fact237 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1381 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic85 _ _ Shared01.fact245 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1382 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic85 _ _ Shared01.fact256 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1383 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h3023 : Nonempty (sp68) := condition32
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1384 : ¬(Finite (sp54)) :=
  propLogic85 _ _ Shared01.fact257 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1385 : ¬(Countable (sp54)) :=
  propLogic85 _ _ Shared01.fact254 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1386 : FirstCountableTopology (sp54) :=
  propLogic67 _ _ fact427 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1387 : SecondCountableTopology (sp54) :=
  propLogic67 _ _ fact429 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1388 : BaireSpace (sp54) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1389 : T0Space (sp54) :=
  propLogic67 _ _ Shared01.fact261 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1390 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic15 _ _ fact503 («conditional_rule.closed-extension-t-d» (X := (sp10)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1391 : Nonempty (CofiniteTopology ℕ) := by
  have h3043 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h3043
  have h3042 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h3043
    exact (inferInstance))
  exact h3042
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1392 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h3044 : Nonempty (CofiniteTopology ℕ) := condition1391
  let : Nonempty (CofiniteTopology ℕ) := h3044
  have h3045 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  let : Nonempty TopologyByExample.NatTopScottSpace := h3045
  have h3041 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h3041
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1393 : Nonempty (sp10) := by
  have h3046 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition1392
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h3046
  have h3040 : Nonempty (sp10) := inferInstance
  exact h3040
private theorem fact1394 : ¬(T1Space (sp1)) :=
  have _h3047 : Nonempty (sp10) := condition1393
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp10)))
private theorem fact1395 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3050 : Nonempty (sp10) := condition1393
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp10)))
private theorem fact1396 : ¬(T2Space (sp1)) :=
  have _h3053 : Nonempty (sp10) := condition1393
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp10)))
private theorem fact1397 : TopologyByExample.DSpace (sp1) :=
  propLogic19 _ _ fact508 («conditional_rule.closed-extension-d-space» (X := (sp10)))
private theorem fact1398 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic15 _ _ fact509 («conditional_rule.closed-extension-well-filtered» (X := (sp10)))
private theorem fact1399 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic15 _ _ fact510 («conditional_rule.closed-extension-sober» (X := (sp10)))
private theorem fact1400 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic12 _ _ fact511 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp10)))
private theorem fact1401 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic24 _ _ _ fact512 («conditional_rule.closed-extension-scott» (X := (sp10)))
private theorem fact1402 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic15 _ _ fact513 («conditional_rule.closed-extension-b-space» (X := (sp10)))
private theorem fact1403 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic15 _ _ fact514 («conditional_rule.closed-extension-c-space» (X := (sp10)))
private theorem fact1404 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic19 _ _ fact516 («conditional_rule.closed-extension-core-compact» (X := (sp10)))
private theorem fact1405 : ¬(CompactSpace (sp1)) :=
  propLogic15 _ _ fact520 («conditional_rule.closed-extension-compact» (X := (sp10)))
private theorem fact1406 : LocallyCompactSpace (sp1) :=
  propLogic19 _ _ fact522 («conditional_rule.closed-extension-locally-compact» (X := (sp10)))
private theorem fact1407 : PrespectralSpace (sp1) :=
  propLogic19 _ _ fact524 («conditional_rule.closed-extension-compact-open-basis» (X := (sp10)))
private theorem fact1408 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic15 _ _ fact526 («conditional_rule.closed-extension-coherent» (X := (sp10)))
private theorem fact1409 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic15 _ _ fact528 («conditional_rule.closed-extension-noetherian» (X := (sp10)))
private theorem fact1410 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3082 : Nonempty (sp10) := condition1393
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp10)))
private theorem fact1411 : ¬(Finite (sp1)) :=
  propLogic15 _ _ fact530 («conditional_rule.closed-extension-finite» (X := (sp10)))
private theorem fact1412 : ¬(Countable (sp1)) :=
  propLogic15 _ _ fact532 («conditional_rule.closed-extension-countable» (X := (sp10)))
private theorem fact1413 : FirstCountableTopology (sp1) :=
  propLogic19 _ _ fact534 («conditional_rule.closed-extension-first-countable» (X := (sp10)))
private theorem fact1414 : SecondCountableTopology (sp1) :=
  propLogic19 _ _ fact536 («conditional_rule.closed-extension-second-countable» (X := (sp10)))
private theorem fact1415 : BaireSpace (sp1) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp10)))
private theorem fact1416 : T0Space (sp1) :=
  propLogic19 _ _ fact539 («conditional_rule.closed-extension-t0» (X := (sp10)))
private theorem fact1417 : TopologyByExample.TDSpace (sp13) :=
  propLogic19 _ _ fact540 («conditional_rule.closed-extension-t-d» (X := (sp33)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1418 : Nonempty (sp33) := by
  have h3100 : Nonempty TopologyByExample.KhalimskyLine := condition517
  let : Nonempty TopologyByExample.KhalimskyLine := h3100
  have h3099 : Nonempty (sp33) := inferInstance
  exact h3099
private theorem fact1419 : ¬(T1Space (sp13)) :=
  have _h3101 : Nonempty (sp33) := condition1418
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp33)))
private theorem fact1420 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h3104 : Nonempty (sp33) := condition1418
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp33)))
private theorem fact1421 : ¬(T2Space (sp13)) :=
  have _h3107 : Nonempty (sp33) := condition1418
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp33)))
private theorem fact1422 : TopologyByExample.DSpace (sp13) :=
  propLogic19 _ _ fact544 («conditional_rule.closed-extension-d-space» (X := (sp33)))
private theorem fact1423 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic15 _ _ fact545 («conditional_rule.closed-extension-well-filtered» (X := (sp33)))
private theorem fact1424 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic15 _ _ fact546 («conditional_rule.closed-extension-sober» (X := (sp33)))
private theorem fact1425 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic12 _ _ fact547 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp33)))
private theorem fact1426 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic24 _ _ _ fact548 («conditional_rule.closed-extension-scott» (X := (sp33)))
private theorem fact1427 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic15 _ _ fact549 («conditional_rule.closed-extension-b-space» (X := (sp33)))
private theorem fact1428 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic15 _ _ fact550 («conditional_rule.closed-extension-c-space» (X := (sp33)))
private theorem fact1429 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic19 _ _ fact551 («conditional_rule.closed-extension-core-compact» (X := (sp33)))
private theorem fact1430 : ¬(CompactSpace (sp13)) :=
  propLogic15 _ _ fact552 («conditional_rule.closed-extension-compact» (X := (sp33)))
private theorem fact1431 : LocallyCompactSpace (sp13) :=
  propLogic19 _ _ fact553 («conditional_rule.closed-extension-locally-compact» (X := (sp33)))
private theorem fact1432 : PrespectralSpace (sp13) :=
  propLogic19 _ _ fact554 («conditional_rule.closed-extension-compact-open-basis» (X := (sp33)))
private theorem fact1433 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic15 _ _ fact555 («conditional_rule.closed-extension-coherent» (X := (sp33)))
private theorem fact1434 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic15 _ _ fact556 («conditional_rule.closed-extension-noetherian» (X := (sp33)))
private theorem fact1435 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h3136 : Nonempty (sp33) := condition1418
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp33)))
private theorem fact1436 : ¬(Finite (sp13)) :=
  propLogic15 _ _ fact558 («conditional_rule.closed-extension-finite» (X := (sp33)))
private theorem fact1437 : ¬(Countable (sp13)) :=
  propLogic15 _ _ fact559 («conditional_rule.closed-extension-countable» (X := (sp33)))
private theorem fact1438 : FirstCountableTopology (sp13) :=
  propLogic19 _ _ fact560 («conditional_rule.closed-extension-first-countable» (X := (sp33)))
private theorem fact1439 : SecondCountableTopology (sp13) :=
  propLogic19 _ _ fact561 («conditional_rule.closed-extension-second-countable» (X := (sp33)))
private theorem fact1440 : BaireSpace (sp13) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp33)))
private theorem fact1441 : T0Space (sp13) :=
  propLogic19 _ _ fact563 («conditional_rule.closed-extension-t0» (X := (sp33)))
private theorem fact1442 : ¬(TopologyByExample.TDSpace (sp24)) :=
  propLogic11 _ _ _ Shared03.fact161 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1443 : ¬(T1Space (sp24)) :=
  propLogic11 _ _ _ Shared02.fact1059 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1444 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic11 _ _ _ Shared02.fact1050 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1445 : ¬(T2Space (sp24)) :=
  propLogic11 _ _ _ Shared02.fact1061 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1446 : TopologyByExample.DSpace (sp24) :=
  propLogic18 _ _ _ Shared03.fact531 fact507 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1447 : TopologyByExample.SoberSpace (sp50) :=
  propLogic37 _ _ _ Shared02.fact336 Shared03.fact22 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1448 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic4 _ _ fact1447 (fun _ ↦ «conditional_rule.sober-implies-well-filtered» (X := (sp50)))
private theorem fact1449 : TopologyByExample.WellFilteredSpace (sp24) :=
  propLogic18 _ _ _ Shared03.fact533 fact1448 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1450 : TopologyByExample.SoberSpace (sp24) :=
  propLogic18 _ _ _ Shared03.fact532 fact1447 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1451 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic11 _ _ _ Shared03.fact524 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1452 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h3172 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h3173 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic79 _ _ _ _ _ Shared03.fact35 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1453 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic14 _ _ _ fact1452 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1454 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h3178 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h3179 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic38 _ _ _ Shared03.fact19 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1455 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic14 _ _ _ fact1454 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1456 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h3184 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h3185 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic38 _ _ _ Shared03.fact18 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1457 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic14 _ _ _ fact1456 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1458 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic18 _ _ _ Shared03.fact119 fact515 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1459 : ¬(CompactSpace (sp24)) :=
  propLogic14 _ _ _ fact519 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1460 : LocallyCompactSpace (sp24) :=
  propLogic18 _ _ _ Shared03.fact118 fact521 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1461 : PrespectralSpace (sp24) :=
  propLogic18 _ _ _ Shared03.fact543 fact523 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1462 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic14 _ _ _ fact525 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1463 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic14 _ _ _ fact527 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1464 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic11 _ _ _ Shared02.fact1065 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1465 : ¬(Finite (sp24)) :=
  propLogic11 _ _ _ Shared03.fact1020 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1466 : ¬(Countable (sp24)) :=
  propLogic14 _ _ _ fact531 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1467 : FirstCountableTopology (sp24) :=
  propLogic18 _ _ _ Shared03.fact558 fact533 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1468 : SecondCountableTopology (sp24) :=
  propLogic18 _ _ _ Shared03.fact557 fact535 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1469 : BaireSpace (sp50) :=
  have _h3212 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h3213 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic50 _ _ _ _ _ _ _ Shared02.fact318 Shared03.fact21 Shared03.fact23 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1470 : BaireSpace (sp24) :=
  propLogic18 _ _ _ Shared00.fact273 fact1469 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1471 : T0Space (sp24) :=
  propLogic18 _ _ _ Shared03.fact167 fact538 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1472 : TopologyByExample.TDSpace (sp50) :=
  propLogic37 _ _ _ Shared02.fact338 Shared03.fact36 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1473 : ¬(T1Space (sp50)) :=
  have _h3221 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h3222 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic40 _ _ _ Shared03.fact986 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1474 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h3225 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h3226 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic54 _ _ _ Shared03.fact33 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1475 : ¬(T2Space (sp50)) :=
  have _h3229 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h3230 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic38 _ _ _ Shared03.fact38 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1476 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h3233 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h3234 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic38 _ _ _ Shared03.fact17 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1477 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h3237 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h3238 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic38 _ _ _ Shared03.fact15 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1478 : ¬(Finite (sp50)) :=
  have _h3241 : Nonempty TopologyByExample.KhalimskyLine := condition517
  have _h3242 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition518
  propLogic38 _ _ _ Shared03.fact30 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1479 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic15 _ _ fact631 («conditional_rule.closed-extension-t-d» (X := (sp15)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1480 : Nonempty (sp15) := by
  have h3248 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  let : Nonempty TopologyByExample.NatTopScottSpace := h3248
  have h3247 : Nonempty (sp15) := inferInstance
  exact h3247
private theorem fact1481 : ¬(T1Space (sp2)) :=
  have _h3249 : Nonempty (sp15) := condition1480
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp15)))
private theorem fact1482 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3252 : Nonempty (sp15) := condition1480
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp15)))
private theorem fact1483 : ¬(T2Space (sp2)) :=
  have _h3255 : Nonempty (sp15) := condition1480
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp15)))
private theorem fact1484 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic15 _ _ fact636 («conditional_rule.closed-extension-d-space» (X := (sp15)))
private theorem fact1485 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic15 _ _ fact638 («conditional_rule.closed-extension-well-filtered» (X := (sp15)))
private theorem fact1486 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic15 _ _ fact640 («conditional_rule.closed-extension-sober» (X := (sp15)))
private theorem fact1487 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ fact641 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp15)))
private theorem fact1488 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic24 _ _ _ fact643 («conditional_rule.closed-extension-scott» (X := (sp15)))
private theorem fact1489 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic15 _ _ fact645 («conditional_rule.closed-extension-b-space» (X := (sp15)))
private theorem fact1490 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic15 _ _ fact647 («conditional_rule.closed-extension-c-space» (X := (sp15)))
private theorem fact1491 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic19 _ _ fact649 («conditional_rule.closed-extension-core-compact» (X := (sp15)))
private theorem fact1492 : ¬(CompactSpace (sp2)) :=
  propLogic15 _ _ fact651 («conditional_rule.closed-extension-compact» (X := (sp15)))
private theorem fact1493 : LocallyCompactSpace (sp2) :=
  propLogic19 _ _ fact653 («conditional_rule.closed-extension-locally-compact» (X := (sp15)))
private theorem fact1494 : PrespectralSpace (sp2) :=
  propLogic19 _ _ fact655 («conditional_rule.closed-extension-compact-open-basis» (X := (sp15)))
private theorem fact1495 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic19 _ _ fact657 («conditional_rule.closed-extension-coherent» (X := (sp15)))
private theorem fact1496 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic15 _ _ fact659 («conditional_rule.closed-extension-noetherian» (X := (sp15)))
private theorem fact1497 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3284 : Nonempty (sp15) := condition1480
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp15)))
private theorem fact1498 : ¬(Finite (sp2)) :=
  propLogic15 _ _ fact661 («conditional_rule.closed-extension-finite» (X := (sp15)))
private theorem fact1499 : Countable (sp2) :=
  propLogic19 _ _ fact663 («conditional_rule.closed-extension-countable» (X := (sp15)))
private theorem fact1500 : FirstCountableTopology (sp2) :=
  propLogic19 _ _ fact665 («conditional_rule.closed-extension-first-countable» (X := (sp15)))
private theorem fact1501 : SecondCountableTopology (sp2) :=
  propLogic19 _ _ fact667 («conditional_rule.closed-extension-second-countable» (X := (sp15)))
private theorem fact1502 : BaireSpace (sp2) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp15)))
private theorem fact1503 : T0Space (sp2) :=
  propLogic19 _ _ fact671 («conditional_rule.closed-extension-t0» (X := (sp15)))
private theorem fact1504 : TopologyByExample.TDSpace (sp19) :=
  propLogic19 _ _ fact672 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1505 : Nonempty (sp40) := by
  have h3302 : Nonempty TopologyByExample.KhalimskyLine := condition517
  let : Nonempty TopologyByExample.KhalimskyLine := h3302
  have h3301 : Nonempty (sp40) := inferInstance
  exact h3301
private theorem fact1506 : ¬(T1Space (sp19)) :=
  have _h3303 : Nonempty (sp40) := condition1505
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1507 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h3306 : Nonempty (sp40) := condition1505
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1508 : ¬(T2Space (sp19)) :=
  have _h3309 : Nonempty (sp40) := condition1505
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1509 : ¬(TopologyByExample.DSpace (sp19)) :=
  propLogic15 _ _ fact635 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1510 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic15 _ _ fact637 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1511 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic15 _ _ fact639 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1512 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic12 _ _ fact676 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1513 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic24 _ _ _ fact642 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1514 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic15 _ _ fact644 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1515 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic15 _ _ fact646 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1516 : TopologyByExample.CoreCompactSpace (sp19) :=
  propLogic19 _ _ fact648 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1517 : ¬(CompactSpace (sp19)) :=
  propLogic15 _ _ fact650 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1518 : LocallyCompactSpace (sp19) :=
  propLogic19 _ _ fact652 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1519 : PrespectralSpace (sp19) :=
  propLogic19 _ _ fact654 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1520 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic19 _ _ fact656 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1521 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic15 _ _ fact658 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1522 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3338 : Nonempty (sp40) := condition1505
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1523 : ¬(Finite (sp19)) :=
  propLogic15 _ _ fact678 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1524 : Countable (sp19) :=
  propLogic19 _ _ fact662 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1525 : FirstCountableTopology (sp19) :=
  propLogic19 _ _ fact664 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1526 : SecondCountableTopology (sp19) :=
  propLogic19 _ _ fact666 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1527 : BaireSpace (sp19) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1528 : T0Space (sp19) :=
  propLogic19 _ _ fact670 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1529 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic15 _ _ fact679 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1530 : ¬(T1Space (sp16)) :=
  have _h3355 : Nonempty (sp38) := condition758
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1531 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h3358 : Nonempty (sp38) := condition758
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1532 : ¬(T2Space (sp16)) :=
  have _h3361 : Nonempty (sp38) := condition758
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1533 : TopologyByExample.DSpace (sp16) :=
  propLogic19 _ _ fact683 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1534 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic15 _ _ fact684 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1535 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic15 _ _ fact685 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1536 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic12 _ _ fact686 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1537 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic24 _ _ _ fact687 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1538 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic15 _ _ fact688 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1539 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic15 _ _ fact689 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1540 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic19 _ _ fact690 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1541 : ¬(CompactSpace (sp16)) :=
  propLogic15 _ _ fact691 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1542 : LocallyCompactSpace (sp16) :=
  propLogic19 _ _ fact692 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1543 : PrespectralSpace (sp16) :=
  propLogic19 _ _ fact693 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1544 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic19 _ _ fact694 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1545 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic15 _ _ fact695 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1546 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h3390 : Nonempty (sp38) := condition758
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1547 : ¬(Finite (sp16)) :=
  propLogic15 _ _ fact697 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1548 : Countable (sp16) :=
  propLogic19 _ _ fact698 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1549 : FirstCountableTopology (sp16) :=
  propLogic19 _ _ fact699 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1550 : SecondCountableTopology (sp16) :=
  propLogic19 _ _ fact700 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1551 : BaireSpace (sp16) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1552 : T0Space (sp16) :=
  propLogic19 _ _ fact702 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1553 : TopologyByExample.TDSpace (sp41) :=
  propLogic19 _ _ fact703 («conditional_rule.closed-extension-t-d» (X := (sp65)))
private theorem fact1554 : ¬(T1Space (sp41)) :=
  have _h3407 : Nonempty (sp65) := condition783
  propLogic22 _ («conditional_rule.closed-extension-not-t1» (X := (sp65)))
private theorem fact1555 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3410 : Nonempty (sp65) := condition783
  propLogic22 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp65)))
private theorem fact1556 : ¬(T2Space (sp41)) :=
  have _h3413 : Nonempty (sp65) := condition783
  propLogic22 _ («conditional_rule.closed-extension-not-t2» (X := (sp65)))
private theorem fact1557 : TopologyByExample.DSpace (sp41) :=
  propLogic19 _ _ fact707 («conditional_rule.closed-extension-d-space» (X := (sp65)))
private theorem fact1558 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic15 _ _ fact708 («conditional_rule.closed-extension-well-filtered» (X := (sp65)))
private theorem fact1559 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic15 _ _ fact709 («conditional_rule.closed-extension-sober» (X := (sp65)))
private theorem fact1560 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic12 _ _ fact710 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp65)))
private theorem fact1561 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic24 _ _ _ fact711 («conditional_rule.closed-extension-scott» (X := (sp65)))
private theorem fact1562 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic15 _ _ fact712 («conditional_rule.closed-extension-b-space» (X := (sp65)))
private theorem fact1563 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic15 _ _ fact713 («conditional_rule.closed-extension-c-space» (X := (sp65)))
private theorem fact1564 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic19 _ _ fact714 («conditional_rule.closed-extension-core-compact» (X := (sp65)))
private theorem fact1565 : ¬(CompactSpace (sp41)) :=
  propLogic15 _ _ fact715 («conditional_rule.closed-extension-compact» (X := (sp65)))
private theorem fact1566 : LocallyCompactSpace (sp41) :=
  propLogic19 _ _ fact716 («conditional_rule.closed-extension-locally-compact» (X := (sp65)))
private theorem fact1567 : PrespectralSpace (sp41) :=
  propLogic19 _ _ fact717 («conditional_rule.closed-extension-compact-open-basis» (X := (sp65)))
private theorem fact1568 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic19 _ _ fact718 («conditional_rule.closed-extension-coherent» (X := (sp65)))
private theorem fact1569 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic15 _ _ fact719 («conditional_rule.closed-extension-noetherian» (X := (sp65)))
private theorem fact1570 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3442 : Nonempty (sp65) := condition783
  propLogic22 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp65)))
private theorem fact1571 : ¬(Finite (sp41)) :=
  propLogic15 _ _ fact721 («conditional_rule.closed-extension-finite» (X := (sp65)))
private theorem fact1572 : Countable (sp41) :=
  propLogic19 _ _ fact722 («conditional_rule.closed-extension-countable» (X := (sp65)))
private theorem fact1573 : FirstCountableTopology (sp41) :=
  propLogic19 _ _ fact723 («conditional_rule.closed-extension-first-countable» (X := (sp65)))
private theorem fact1574 : SecondCountableTopology (sp41) :=
  propLogic19 _ _ fact724 («conditional_rule.closed-extension-second-countable» (X := (sp65)))
private theorem fact1575 : BaireSpace (sp41) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp65)))
private theorem fact1576 : T0Space (sp41) :=
  propLogic19 _ _ fact726 («conditional_rule.closed-extension-t0» (X := (sp65)))
private theorem fact1577 : TopologyByExample.DSpace (sp55) :=
  propLogic39 _ _ _ Shared03.fact531 Shared02.fact324 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1578 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic39 _ _ _ Shared03.fact533 Shared02.fact342 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1579 : TopologyByExample.SoberSpace (sp55) :=
  propLogic39 _ _ _ Shared03.fact532 Shared02.fact336 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1580 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic39 _ _ _ Shared02.fact1053 Shared02.fact334 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1581 : BaireSpace (sp55) :=
  propLogic39 _ _ _ Shared00.fact273 Shared02.fact318 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1582 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic85 _ _ fact757 («conditional_rule.closed-extension-t-d» (X := (sp18)))
private theorem fact1583 : ¬(T1Space (sp3)) :=
  propLogic1 _ _ fact1582 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1584 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic85 _ _ fact763 («conditional_rule.closed-extension-well-filtered» (X := (sp18)))
private theorem fact1585 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic0 _ _ fact1584 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1586 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp18)))
private theorem fact1587 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp18)) :=
  have _h3479 : Nonempty (sp38) := condition758
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1588 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic21 _ _ fact1587 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp18)))
private theorem fact1589 : ¬(T2Space (sp3)) :=
  propLogic32 _ _ _ fact1586 fact1588 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1590 : TopologyByExample.DSpace (sp3) :=
  propLogic67 _ _ fact762 («conditional_rule.closed-extension-d-space» (X := (sp18)))
private theorem fact1591 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic85 _ _ fact764 («conditional_rule.closed-extension-sober» (X := (sp18)))
private theorem fact1592 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic21 _ _ fact765 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp18)))
private theorem fact1593 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic98 _ _ _ fact766 («conditional_rule.closed-extension-scott» (X := (sp18)))
private theorem fact1594 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic85 _ _ fact767 («conditional_rule.closed-extension-b-space» (X := (sp18)))
private theorem fact1595 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic85 _ _ fact768 («conditional_rule.closed-extension-c-space» (X := (sp18)))
private theorem fact1596 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic67 _ _ fact769 («conditional_rule.closed-extension-core-compact» (X := (sp18)))
private theorem fact1597 : CompactSpace (sp3) :=
  propLogic67 _ _ fact770 («conditional_rule.closed-extension-compact» (X := (sp18)))
private theorem fact1598 : LocallyCompactSpace (sp3) :=
  propLogic67 _ _ fact771 («conditional_rule.closed-extension-locally-compact» (X := (sp18)))
private theorem fact1599 : PrespectralSpace (sp3) :=
  propLogic67 _ _ fact772 («conditional_rule.closed-extension-compact-open-basis» (X := (sp18)))
private theorem fact1600 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic67 _ _ fact773 («conditional_rule.closed-extension-coherent» (X := (sp18)))
private theorem fact1601 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic85 _ _ fact774 («conditional_rule.closed-extension-noetherian» (X := (sp18)))
private theorem fact1602 : PreconnectedSpace (sp3) :=
  propLogic3 _ _ fact1586 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1603 : ¬(IndiscreteTopology (sp3)) :=
  propLogic0 _ _ fact1601 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1604 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic42 _ _ _ fact1602 fact1603 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1605 : ¬(Finite (sp3)) :=
  propLogic85 _ _ fact776 («conditional_rule.closed-extension-finite» (X := (sp18)))
private theorem fact1606 : Countable (sp3) :=
  propLogic67 _ _ fact777 («conditional_rule.closed-extension-countable» (X := (sp18)))
private theorem fact1607 : FirstCountableTopology (sp3) :=
  propLogic67 _ _ fact778 («conditional_rule.closed-extension-first-countable» (X := (sp18)))
private theorem fact1608 : SecondCountableTopology (sp3) :=
  propLogic67 _ _ fact779 («conditional_rule.closed-extension-second-countable» (X := (sp18)))
private theorem fact1609 : BaireSpace (sp3) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp18)))
private theorem fact1610 : T0Space (sp3) :=
  propLogic67 _ _ fact781 («conditional_rule.closed-extension-t0» (X := (sp18)))
private theorem fact1611 : TopologyByExample.TDSpace (sp22) :=
  propLogic67 _ _ fact782 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1612 : TopologyByExample.PathPreconnectedSpace (sp22) :=
  propLogic16 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1613 : PreconnectedSpace (sp22) :=
  propLogic3 _ _ fact1612 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp22)))
private theorem fact1614 : TopologyByExample.HasIsolatedPoint (sp22) :=
  propLogic16 _ («conditional_rule.closed-extension-isolated-point» (X := (sp44)))
private theorem fact1615 : PreconnectedSpace (sp44) :=
  propLogic16 _ («conditional_rule.open-extension-connected» (X := (sp65)))
private theorem fact1616 : ¬(TotallyDisconnectedSpace (sp65)) :=
  propLogic38 _ _ _ Shared01.fact38 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1617 : ¬(TopologyByExample.HasDispersionPoint (sp44)) :=
  propLogic114 _ _ fact1616 («conditional_rule.open-extension-dispersion-point» (X := (sp65)))
private theorem fact1618 : ¬(CompletelyNormalSpace (sp65)) :=
  propLogic38 _ _ _ Shared01.fact23 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1619 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic15 _ _ fact1618 («conditional_rule.open-extension-completely-normal» (X := (sp65)))
private theorem fact1620 : ¬(TopologyByExample.BiconnectedSpace (sp44)) :=
  propLogic116 _ _ _ _ fact784 fact1617 fact1619 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp44)) (h1 := h1) (h3 := h3))
private theorem fact1621 : ¬(TopologyByExample.BiconnectedSpace (sp22)) :=
  propLogic117 _ _ _ fact1615 fact1620 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp44)))
private theorem fact1622 : ¬(Subsingleton (sp22)) :=
  propLogic1 _ _ fact1621 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp22)))
private theorem fact1623 : ¬(T1Space (sp22)) :=
  propLogic41 _ _ _ _ fact1613 fact1614 fact1622 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp22)))
private theorem fact1624 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic85 _ _ fact788 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1625 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic0 _ _ fact1624 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp22)))
private theorem fact1626 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3558 : Nonempty (sp65) := condition783
  propLogic22 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp65)))
private theorem fact1627 : ¬(TopologyByExample.ArcConnectedSpace (sp22)) :=
  propLogic21 _ _ fact1626 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1628 : ¬(T2Space (sp22)) :=
  propLogic32 _ _ _ fact1612 fact1627 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp22)))
private theorem fact1629 : TopologyByExample.DSpace (sp22) :=
  propLogic67 _ _ fact787 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1630 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic85 _ _ fact789 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1631 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic21 _ _ fact790 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1632 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic98 _ _ _ fact791 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1633 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic85 _ _ fact792 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1634 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic85 _ _ fact793 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1635 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic67 _ _ fact794 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1636 : CompactSpace (sp22) :=
  propLogic67 _ _ fact795 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1637 : LocallyCompactSpace (sp22) :=
  propLogic67 _ _ fact796 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1638 : PrespectralSpace (sp22) :=
  propLogic67 _ _ fact797 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1639 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic67 _ _ fact798 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1640 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic85 _ _ fact799 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1641 : ¬(IndiscreteTopology (sp22)) :=
  propLogic0 _ _ fact1640 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp22)))
private theorem fact1642 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic42 _ _ _ fact1613 fact1641 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp22)))
private theorem fact1643 : ¬(Finite (sp22)) :=
  propLogic85 _ _ fact801 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1644 : Countable (sp22) :=
  propLogic67 _ _ fact802 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1645 : FirstCountableTopology (sp22) :=
  propLogic67 _ _ fact803 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1646 : SecondCountableTopology (sp22) :=
  propLogic67 _ _ fact804 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1647 : BaireSpace (sp22) :=
  propLogic16 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1648 : T0Space (sp22) :=
  propLogic67 _ _ fact806 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1649 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic15 _ _ Shared01.fact1009 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1650 : Nonempty (sp55) := by
  have h3606 : Nonempty TopologyByExample.NatTopScottSpace := condition808
  let : Nonempty TopologyByExample.NatTopScottSpace := h3606
  have h3605 : Nonempty (sp55) := inferInstance
  exact h3605
private theorem fact1651 : ¬(T1Space (sp29)) :=
  have _h3607 : Nonempty (sp55) := condition1650
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1652 : ¬(TopologyByExample.KCSpace (sp29)) :=
  have _h3610 : Nonempty (sp55) := condition1650
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1653 : ¬(T2Space (sp29)) :=
  have _h3613 : Nonempty (sp55) := condition1650
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1654 : TopologyByExample.DSpace (sp29) :=
  propLogic19 _ _ fact1577 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1655 : TopologyByExample.WellFilteredSpace (sp29) :=
  propLogic19 _ _ fact1578 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1656 : TopologyByExample.SoberSpace (sp29) :=
  propLogic19 _ _ fact1579 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1657 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic15 _ _ Shared01.fact986 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1658 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic19 _ _ fact1580 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1659 : TopologyByExample.BSpace (sp29) :=
  propLogic19 _ _ Shared01.fact987 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1660 : TopologyByExample.CSpace (sp29) :=
  propLogic19 _ _ Shared01.fact989 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1661 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic19 _ _ Shared01.fact995 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1662 : CompactSpace (sp29) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1663 : LocallyCompactSpace (sp29) :=
  propLogic19 _ _ Shared01.fact1006 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1664 : PrespectralSpace (sp29) :=
  propLogic19 _ _ Shared01.fact994 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1665 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic19 _ _ Shared01.fact991 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1666 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic15 _ _ Shared01.fact1007 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1667 : ¬(ZeroDimensionalSpace (sp29)) :=
  have _h3642 : Nonempty (sp55) := condition1650
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1668 : ¬(Finite (sp29)) :=
  propLogic15 _ _ Shared01.fact998 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1669 : Countable (sp29) :=
  propLogic19 _ _ Shared01.fact996 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1670 : FirstCountableTopology (sp29) :=
  propLogic19 _ _ Shared01.fact999 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1671 : SecondCountableTopology (sp29) :=
  propLogic19 _ _ Shared01.fact1008 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1672 : BaireSpace (sp29) :=
  propLogic19 _ _ fact1581 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1673 : T0Space (sp29) :=
  propLogic19 _ _ Shared01.fact1010 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1674 : TopologyByExample.TDSpace (sp60) :=
  propLogic19 _ _ Shared02.fact338 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1675 : ¬(T1Space (sp60)) :=
  have _h3659 : Nonempty TopologyByExample.KhalimskyLine := condition517
  propLogic22 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1676 : ¬(TopologyByExample.KCSpace (sp60)) :=
  have _h3662 : Nonempty TopologyByExample.KhalimskyLine := condition517
  propLogic22 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1677 : ¬(T2Space (sp60)) :=
  have _h3665 : Nonempty TopologyByExample.KhalimskyLine := condition517
  propLogic22 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1678 : TopologyByExample.DSpace (sp60) :=
  propLogic19 _ _ Shared02.fact324 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1679 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic19 _ _ Shared02.fact342 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1680 : TopologyByExample.SoberSpace (sp60) :=
  propLogic19 _ _ Shared02.fact336 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1681 : AlexandrovDiscrete (sp60) :=
  propLogic19 _ _ Shared03.fact946 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1682 : TopologyByExample.ScottTopologySpace (sp60) :=
  propLogic19 _ _ Shared02.fact334 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1683 : TopologyByExample.BSpace (sp60) :=
  propLogic19 _ _ Shared03.fact947 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1684 : TopologyByExample.CSpace (sp60) :=
  propLogic19 _ _ Shared03.fact949 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1685 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic19 _ _ Shared03.fact960 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1686 : CompactSpace (sp60) :=
  propLogic16 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1687 : LocallyCompactSpace (sp60) :=
  propLogic19 _ _ Shared03.fact959 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1688 : PrespectralSpace (sp60) :=
  propLogic19 _ _ Shared03.fact957 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1689 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic19 _ _ Shared03.fact951 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1690 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic15 _ _ Shared03.fact974 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1691 : ¬(ZeroDimensionalSpace (sp60)) :=
  have _h3694 : Nonempty TopologyByExample.KhalimskyLine := condition517
  propLogic22 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1692 : ¬(Finite (sp60)) :=
  propLogic15 _ _ Shared03.fact963 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1693 : Countable (sp60) :=
  propLogic19 _ _ Shared03.fact976 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1694 : FirstCountableTopology (sp60) :=
  propLogic19 _ _ Shared03.fact965 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1695 : SecondCountableTopology (sp60) :=
  propLogic19 _ _ Shared03.fact977 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1696 : BaireSpace (sp60) :=
  propLogic19 _ _ Shared02.fact318 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1697 : T0Space (sp60) :=
  propLogic19 _ _ Shared03.fact981 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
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
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact107, fact108, fact111, fact113, fact115, fact117, fact119, fact121, fact123, fact125, fact127, fact129, fact131, fact133, fact135, fact137, fact139, fact141, fact143, fact145, fact147, fact149, fact151⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false fact107) (dec_false fact108) (dec_false fact111) (dec_false fact113) (dec_true fact115) (dec_false fact117) (dec_false fact119) (dec_false fact121) (dec_false fact123) (dec_false fact125) (dec_false fact127) (dec_true fact129) (dec_false fact131) (dec_true fact133) (dec_false fact135) (dec_false fact137) (dec_false fact139) (dec_false fact141) (dec_false fact143) (dec_false fact145) (dec_false fact147) (dec_false fact149) (dec_false fact151)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, fact153, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact154, fact155, fact110, fact112, fact114, fact116, fact118, fact120, fact122, fact124, fact126, fact128, fact130, fact132, fact134, fact136, fact138, fact140, fact142, fact144, fact146, fact148, fact150⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact154) (dec_true fact155) (dec_false fact110) (dec_false fact112) (dec_true fact114) (dec_false fact116) (dec_false fact118) (dec_false fact120) (dec_false fact122) (dec_false fact124) (dec_false fact126) (dec_true fact128) (dec_false fact130) (dec_true fact132) (dec_false fact134) (dec_false fact136) (dec_false fact138) (dec_false fact140) (dec_false fact142) (dec_false fact144) (dec_false fact146) (dec_false fact148) (dec_false fact150)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, fact152, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact159, fact160, fact162, fact163, fact165, fact167, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact179, fact180, fact185, fact186, fact188, fact189, fact190, fact195⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact159) (dec_true fact160) (dec_true fact162) (dec_true fact163) (dec_true fact165) (dec_true fact167) (dec_true fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_false fact175) (dec_false fact176) (dec_false fact177) (dec_true fact179) (dec_false fact180) (dec_false fact185) (dec_false fact186) (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact195)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact197, realises179⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210, fact211, fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact198) (dec_false fact199) (dec_false fact200) (dec_false fact201) (dec_true fact202) (dec_false fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_false fact208) (dec_true fact209) (dec_false fact210) (dec_true fact211) (dec_false fact212) (dec_false fact213) (dec_false fact214) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact221, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236, fact237, fact238, fact239, fact240, fact241, fact242, fact243, fact244⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact222) (dec_true fact223) (dec_false fact224) (dec_false fact225) (dec_true fact226) (dec_false fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_true fact233) (dec_false fact234) (dec_true fact235) (dec_false fact236) (dec_false fact237) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact245, realises231⟩
-- 00000000000111000000100: open-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness235 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact246, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises235 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  Core.mk_realises 1062912 (dec_false fact246) (dec_false fact249) (dec_false fact250) (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_true fact259) (dec_true fact260) (dec_true fact261) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_true fact268) (dec_false fact269) (dec_false fact270)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow235 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1062912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact271, realises235⟩
-- 00000000000101010000100: sum(long-ray, real-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness279 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact272, fact273, fact274, fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises279 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  Core.mk_realises 1091584 (dec_false fact272) (dec_false fact273) (dec_false fact274) (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_true fact283) (dec_false fact284) (dec_true fact285) (dec_false fact286) (dec_true fact287) (dec_false fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_true fact292) (dec_false fact293) (dec_false fact294)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow279 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091584 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)), inferInstance, fact295, realises279⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact296, fact297, fact298, fact299, fact300, fact301, fact302, fact303, fact304, fact305, fact306, fact307, fact308, fact309, fact310, fact311, fact312, fact313, fact314, fact315, fact316, fact317, fact318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact296) (dec_false fact297) (dec_false fact298) (dec_false fact299) (dec_true fact300) (dec_false fact301) (dec_false fact302) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact306) (dec_true fact307) (dec_false fact308) (dec_true fact309) (dec_false fact310) (dec_true fact311) (dec_false fact312) (dec_false fact313) (dec_false fact314) (dec_false fact315) (dec_true fact316) (dec_false fact317) (dec_false fact318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact319, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact320, fact321, fact322, fact323, fact324, fact325, fact326, fact327, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact335, fact336, fact337, fact338, fact339, fact340, fact341, fact342⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact320) (dec_false fact321) (dec_false fact322) (dec_false fact323) (dec_true fact324) (dec_false fact325) (dec_false fact326) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact330) (dec_true fact331) (dec_false fact332) (dec_true fact333) (dec_false fact334) (dec_true fact335) (dec_false fact336) (dec_false fact337) (dec_false fact338) (dec_false fact339) (dec_true fact340) (dec_false fact341) (dec_false fact342)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact343, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact344, fact345, fact346, fact347, fact348, fact349, fact350, fact351, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact359, fact360, fact361, fact362, fact363, fact364, fact365, fact366⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact344) (dec_true fact345) (dec_false fact346) (dec_false fact347) (dec_true fact348) (dec_false fact349) (dec_false fact350) (dec_false fact351) (dec_false fact352) (dec_false fact353) (dec_false fact354) (dec_true fact355) (dec_false fact356) (dec_true fact357) (dec_false fact358) (dec_true fact359) (dec_false fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact367, realises283⟩
-- 00000000000111010000100: open-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness287 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) := ⟨fact368, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382, fact383, fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises287 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  Core.mk_realises 1095680 (dec_false fact368) (dec_false fact370) (dec_false fact371) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_true fact381) (dec_true fact382) (dec_false fact383) (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_true fact389) (dec_false fact390) (dec_false fact391)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow287 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095680 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact392, realises287⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact393, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406, fact407, fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact393) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_false fact404) (dec_true fact405) (dec_true fact406) (dec_true fact407) (dec_false fact408) (dec_true fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_true fact414) (dec_false fact415) (dec_false fact416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact417, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact30, fact34, fact36, fact38, fact40, fact42, fact44, fact418, fact419, fact420, fact421, fact70, fact72, fact74, fact422, fact77, fact423, fact424, fact425, fact426, fact428, fact430, fact101⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true fact30) (dec_false fact34) (dec_false fact36) (dec_false fact38) (dec_false fact40) (dec_false fact42) (dec_false fact44) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_true fact70) (dec_false fact72) (dec_true fact74) (dec_false fact422) (dec_false fact77) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact428) (dec_true fact430) (dec_false fact101)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, fact105, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact431, fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_false fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_true fact442) (dec_false fact443) (dec_true fact444) (dec_false fact445) (dec_false fact446) (dec_false fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_true fact451) (dec_true fact452) (dec_false fact453)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact454, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact455, fact456, fact457, fact458, fact460, fact462, fact464, fact465, fact467, fact469, fact471, fact473, fact475, fact477, fact479, fact481, fact483, fact484, fact485, fact487, fact489, fact491, fact493⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact455) (dec_false fact456) (dec_false fact457) (dec_false fact458) (dec_false fact460) (dec_false fact462) (dec_false fact464) (dec_false fact465) (dec_false fact467) (dec_false fact469) (dec_false fact471) (dec_true fact473) (dec_false fact475) (dec_true fact477) (dec_true fact479) (dec_false fact481) (dec_false fact483) (dec_false fact484) (dec_false fact485) (dec_false fact487) (dec_true fact489) (dec_true fact491) (dec_false fact493)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact495, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact496, fact497, fact498, fact499, fact459, fact461, fact463, fact500, fact466, fact468, fact470, fact472, fact474, fact476, fact478, fact480, fact482, fact501, fact502, fact486, fact488, fact490, fact492⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact496) (dec_false fact497) (dec_false fact498) (dec_false fact499) (dec_false fact459) (dec_false fact461) (dec_false fact463) (dec_false fact500) (dec_false fact466) (dec_false fact468) (dec_false fact470) (dec_true fact472) (dec_false fact474) (dec_true fact476) (dec_true fact478) (dec_false fact480) (dec_false fact482) (dec_false fact501) (dec_false fact502) (dec_false fact486) (dec_true fact488) (dec_true fact490) (dec_false fact492)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact494, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact503, fact504, fact505, fact506, fact508, fact509, fact510, fact511, fact512, fact513, fact514, fact516, fact520, fact522, fact524, fact526, fact528, fact529, fact530, fact532, fact534, fact536, fact537⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact503) (dec_false fact504) (dec_false fact505) (dec_false fact506) (dec_true fact508) (dec_false fact509) (dec_false fact510) (dec_false fact511) (dec_false fact512) (dec_false fact513) (dec_false fact514) (dec_true fact516) (dec_false fact520) (dec_true fact522) (dec_true fact524) (dec_false fact526) (dec_false fact528) (dec_false fact529) (dec_false fact530) (dec_false fact532) (dec_true fact534) (dec_true fact536) (dec_false fact537)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact539, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560, fact561, fact562⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact540) (dec_false fact541) (dec_false fact542) (dec_false fact543) (dec_true fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_false fact549) (dec_false fact550) (dec_true fact551) (dec_false fact552) (dec_true fact553) (dec_true fact554) (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact559) (dec_true fact560) (dec_true fact561) (dec_false fact562)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact563, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact571, fact572, fact573, fact574, fact575, fact576, fact577, fact578, fact579, fact580, fact581, fact582, fact583, fact584, fact585, fact586⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_false fact570) (dec_false fact571) (dec_false fact572) (dec_false fact573) (dec_false fact574) (dec_false fact575) (dec_false fact576) (dec_false fact577) (dec_false fact578) (dec_true fact579) (dec_false fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact584) (dec_true fact585) (dec_false fact586)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact587, realises372⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact588, fact590, fact591, fact592, fact593, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact588) (dec_false fact590) (dec_false fact591) (dec_false fact592) (dec_false fact593) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_true fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_false fact605) (dec_false fact606) (dec_false fact607) (dec_false fact608) (dec_true fact609) (dec_true fact610) (dec_false fact611)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact612, realises381⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact158, fact157, fact161, fact156, fact164, fact166, fact168, fact616, fact617, fact621, fact620, fact622, fact625, fact619, fact626, fact178, fact627, fact184, fact629, fact187, fact623, fact630, fact194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact158) (dec_true fact157) (dec_true fact161) (dec_true fact156) (dec_true fact164) (dec_true fact166) (dec_true fact168) (dec_false fact616) (dec_false fact617) (dec_false fact621) (dec_false fact620) (dec_false fact622) (dec_false fact625) (dec_false fact619) (dec_false fact626) (dec_true fact178) (dec_false fact627) (dec_false fact184) (dec_false fact629) (dec_true fact187) (dec_true fact623) (dec_true fact630) (dec_false fact194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact196, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact631, fact632, fact633, fact634, fact636, fact638, fact640, fact641, fact643, fact645, fact647, fact649, fact651, fact653, fact655, fact657, fact659, fact660, fact661, fact663, fact665, fact667, fact669⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact636) (dec_false fact638) (dec_false fact640) (dec_false fact641) (dec_false fact643) (dec_false fact645) (dec_false fact647) (dec_true fact649) (dec_false fact651) (dec_true fact653) (dec_true fact655) (dec_true fact657) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_true fact663) (dec_true fact665) (dec_true fact667) (dec_false fact669)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact671, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact672, fact673, fact674, fact675, fact635, fact637, fact639, fact676, fact642, fact644, fact646, fact648, fact650, fact652, fact654, fact656, fact658, fact677, fact678, fact662, fact664, fact666, fact668⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact672) (dec_false fact673) (dec_false fact674) (dec_false fact675) (dec_false fact635) (dec_false fact637) (dec_false fact639) (dec_false fact676) (dec_false fact642) (dec_false fact644) (dec_false fact646) (dec_true fact648) (dec_false fact650) (dec_true fact652) (dec_true fact654) (dec_true fact656) (dec_false fact658) (dec_false fact677) (dec_false fact678) (dec_true fact662) (dec_true fact664) (dec_true fact666) (dec_false fact668)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact670, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact679) (dec_false fact680) (dec_false fact681) (dec_false fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_true fact690) (dec_false fact691) (dec_true fact692) (dec_true fact693) (dec_true fact694) (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_true fact698) (dec_true fact699) (dec_true fact700) (dec_false fact701)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact702, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact703) (dec_false fact704) (dec_false fact705) (dec_false fact706) (dec_true fact707) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_true fact714) (dec_false fact715) (dec_true fact716) (dec_true fact717) (dec_true fact718) (dec_false fact719) (dec_false fact720) (dec_false fact721) (dec_true fact722) (dec_true fact723) (dec_true fact724) (dec_false fact725)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact726, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact727, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact735, fact737, fact739, fact740, fact741, fact742, fact743, fact745, fact746, fact747, fact748, fact750, fact751, fact752, fact753⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact727) (dec_false fact728) (dec_false fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_false fact734) (dec_true fact735) (dec_true fact737) (dec_true fact739) (dec_true fact740) (dec_false fact741) (dec_true fact742) (dec_true fact743) (dec_true fact745) (dec_false fact746) (dec_false fact747) (dec_false fact748) (dec_true fact750) (dec_true fact751) (dec_true fact752) (dec_false fact753)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact754, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact755, Shared00.fact932, Shared00.fact913, Shared00.fact937, Shared00.fact903, Shared00.fact938, Shared00.fact926, fact756, Shared00.fact920, fact736, fact738, Shared00.fact902, Shared00.fact898, Shared00.fact914, Shared00.fact901, fact744, Shared00.fact915, Shared00.fact939, Shared00.fact905, fact749, Shared00.fact907, Shared00.fact923, Shared00.fact897⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact755) (dec_false Shared00.fact932) (dec_false Shared00.fact913) (dec_false Shared00.fact937) (dec_false Shared00.fact903) (dec_false Shared00.fact938) (dec_false Shared00.fact926) (dec_true fact756) (dec_true Shared00.fact920) (dec_true fact736) (dec_true fact738) (dec_true Shared00.fact902) (dec_false Shared00.fact898) (dec_true Shared00.fact914) (dec_true Shared00.fact901) (dec_true fact744) (dec_false Shared00.fact915) (dec_false Shared00.fact939) (dec_false Shared00.fact905) (dec_true fact749) (dec_true Shared00.fact907) (dec_true Shared00.fact923) (dec_false Shared00.fact897)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact927, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact757, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779, fact780⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact757) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_true fact762) (dec_false fact763) (dec_false fact764) (dec_false fact765) (dec_false fact766) (dec_false fact767) (dec_false fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_true fact773) (dec_false fact774) (dec_false fact775) (dec_false fact776) (dec_true fact777) (dec_true fact778) (dec_true fact779) (dec_false fact780)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact781, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact782, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact782) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_true fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_true fact795) (dec_true fact796) (dec_true fact797) (dec_true fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_true fact802) (dec_true fact803) (dec_true fact804) (dec_false fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact806, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact807, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact807) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_false fact813) (dec_false fact814) (dec_false fact815) (dec_false fact816) (dec_true fact817) (dec_true fact818) (dec_true fact819) (dec_true fact820) (dec_true fact821) (dec_true fact822) (dec_true fact823) (dec_true fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_true fact828) (dec_true fact829) (dec_true fact830) (dec_false fact831)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact832, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact833, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact833) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_false fact838) (dec_false fact839) (dec_false fact840) (dec_true fact841) (dec_true fact842) (dec_true fact843) (dec_true fact844) (dec_true fact845) (dec_true fact846) (dec_true fact847) (dec_true fact848) (dec_true fact849) (dec_false fact850) (dec_false fact851) (dec_false fact852) (dec_true fact853) (dec_true fact854) (dec_true fact855) (dec_false fact856)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact857, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact858, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact858) (dec_false fact861) (dec_false fact862) (dec_false fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_false fact872) (dec_true fact873) (dec_false fact874) (dec_false fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_false fact879) (dec_false fact880) (dec_false fact881) (dec_true fact882)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact883, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨fact884, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false fact884) (dec_false fact887) (dec_false fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_false fact895) (dec_false fact896) (dec_true fact897) (dec_false fact898) (dec_true fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_false fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_true fact908)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, fact909, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact910, fact911, fact912, fact913, fact914, fact916, fact915, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact910) (dec_false fact911) (dec_false fact912) (dec_false fact913) (dec_true fact914) (dec_true fact916) (dec_true fact915) (dec_false fact917) (dec_false fact918) (dec_false fact919) (dec_false fact920) (dec_true fact921) (dec_false fact922) (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_false fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_true fact932)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact933, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact934, fact936, fact937, fact938, fact940, fact943, fact942, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact962⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact934) (dec_false fact936) (dec_false fact937) (dec_false fact938) (dec_true fact940) (dec_true fact943) (dec_true fact942) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_true fact948) (dec_true fact949) (dec_true fact950) (dec_false fact951) (dec_false fact952) (dec_false fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact962)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact963, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact964, fact965, fact966, fact967, fact968, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact964) (dec_false fact965) (dec_false fact966) (dec_false fact967) (dec_true fact968) (dec_true fact970) (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_true fact976) (dec_true fact977) (dec_true fact978) (dec_false fact979) (dec_true fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_true fact988)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact989, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨fact29, fact28, fact52, fact990, fact939, fact969, fact941, fact47, fact49, fact60, fact62, fact69, fact66, fact68, fact59, fact980, fact82, fact58, fact86, fact91, fact96, fact99, fact961⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true fact29) (dec_true fact28) (dec_true fact52) (dec_true fact990) (dec_true fact939) (dec_true fact969) (dec_true fact941) (dec_false fact47) (dec_false fact49) (dec_false fact60) (dec_false fact62) (dec_true fact69) (dec_true fact66) (dec_true fact68) (dec_false fact59) (dec_true fact980) (dec_false fact82) (dec_false fact58) (dec_false fact86) (dec_false fact91) (dec_false fact96) (dec_false fact99) (dec_true fact961)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, fact104, realises629⟩
-- 00000000000101000000101: closed-extension(sum(long-ray, product(real-scott, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness756 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises756 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  Core.mk_realises 5253120 (dec_false fact991) (dec_false fact992) (dec_false fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_false fact999) (dec_false fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_true fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_true fact1011) (dec_false fact1012) (dec_true fact1013)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow756 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253120 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1014, realises756⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1015, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact1015) (dec_false fact1017) (dec_false fact1018) (dec_false fact1019) (dec_true fact1020) (dec_false fact1021) (dec_false fact1022) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_true fact1027) (dec_false fact1028) (dec_true fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_false fact1034) (dec_false fact1035) (dec_true fact1036) (dec_false fact1037) (dec_true fact1038)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1039, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact1040, fact1041, fact1042, fact1043, fact1044, fact1046, fact1045, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact1040) (dec_false fact1041) (dec_false fact1042) (dec_false fact1043) (dec_true fact1044) (dec_true fact1046) (dec_true fact1045) (dec_false fact1047) (dec_false fact1048) (dec_false fact1049) (dec_false fact1050) (dec_true fact1051) (dec_false fact1052) (dec_true fact1053) (dec_false fact1054) (dec_false fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_true fact1060) (dec_false fact1061) (dec_true fact1062)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact1063, realises761⟩
-- 00000000000111000000101: closed-extension(open-extension(sum(long-ray, product(real-scott, cantor-two-origins))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness768 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) := ⟨fact1064, fact1066, fact1068, fact1072, fact1065, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1067, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises768 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  Core.mk_realises 5257216 (dec_false fact1064) (dec_false fact1066) (dec_false fact1068) (dec_false fact1072) (dec_false fact1065) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_true fact1080) (dec_true fact1081) (dec_false fact1082) (dec_false fact1067) (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_true fact1089)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow768 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5257216 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ ((TopologyByExample.RealScottSpace) × (TopologyByExample.CantorTwoOriginsSpace))))), inferInstance, fact1090, realises768⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_true fact1102) (dec_false fact1103) (dec_true fact1104) (dec_false fact1105) (dec_true fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_false fact1110) (dec_true fact1111) (dec_false fact1112) (dec_true fact1113)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact1114, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1115, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact1115) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_true fact1120) (dec_false fact1121) (dec_false fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_false fact1128) (dec_true fact1129) (dec_false fact1130) (dec_true fact1131) (dec_false fact1132) (dec_false fact1133) (dec_false fact1134) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_true fact1138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1139, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact1140) (dec_false fact1141) (dec_false fact1142) (dec_false fact1143) (dec_true fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_false fact1152) (dec_true fact1153) (dec_false fact1154) (dec_true fact1155) (dec_false fact1156) (dec_false fact1157) (dec_false fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_true fact1162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1163, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_true fact1168) (dec_true fact1169) (dec_true fact1170) (dec_false fact1171) (dec_false fact1172) (dec_false fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_true fact1177) (dec_false fact1178) (dec_true fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_false fact1183) (dec_true fact1184) (dec_false fact1185) (dec_true fact1186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1187, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_true fact1193) (dec_true fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_false fact1198) (dec_true fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_true fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_true fact1210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1211, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared02.fact362, Shared02.fact345, Shared02.fact350, Shared02.fact344, Shared02.fact371, Shared02.fact379, Shared02.fact377, Shared02.fact349, Shared02.fact375, Shared02.fact356, Shared02.fact363, Shared02.fact367, Shared02.fact365, Shared02.fact366, Shared02.fact355, Shared02.fact364, Shared02.fact374, Shared02.fact354, Shared02.fact372, Shared02.fact370, Shared02.fact373, Shared02.fact376, Shared02.fact361⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared02.fact362) (dec_true Shared02.fact345) (dec_true Shared02.fact350) (dec_true Shared02.fact344) (dec_true Shared02.fact371) (dec_true Shared02.fact379) (dec_true Shared02.fact377) (dec_false Shared02.fact349) (dec_false Shared02.fact375) (dec_false Shared02.fact356) (dec_false Shared02.fact363) (dec_true Shared02.fact367) (dec_false Shared02.fact365) (dec_true Shared02.fact366) (dec_false Shared02.fact355) (dec_true Shared02.fact364) (dec_false Shared02.fact374) (dec_false Shared02.fact354) (dec_false Shared02.fact372) (dec_false Shared02.fact370) (dec_true Shared02.fact373) (dec_false Shared02.fact376) (dec_true Shared02.fact361)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared02.fact378, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233, fact1234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_true fact1216) (dec_true fact1217) (dec_true fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_false fact1222) (dec_true fact1223) (dec_true fact1224) (dec_true fact1225) (dec_false fact1226) (dec_true fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_false fact1231) (dec_true fact1232) (dec_false fact1233) (dec_true fact1234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1235, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨Shared01.fact934, fact1236, fact1237, fact1238, Shared01.fact922, Shared01.fact938, Shared01.fact932, Shared01.fact908, Shared01.fact928, Shared01.fact909, Shared01.fact915, Shared01.fact919, fact1239, Shared01.fact926, Shared01.fact918, Shared01.fact917, Shared01.fact927, fact1240, Shared01.fact923, Shared01.fact920, Shared01.fact925, Shared01.fact930, Shared01.fact914⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true Shared01.fact934) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_false Shared01.fact922) (dec_false Shared01.fact938) (dec_false Shared01.fact932) (dec_false Shared01.fact908) (dec_false Shared01.fact928) (dec_false Shared01.fact909) (dec_false Shared01.fact915) (dec_false Shared01.fact919) (dec_false fact1239) (dec_false Shared01.fact926) (dec_false Shared01.fact918) (dec_false Shared01.fact917) (dec_false Shared01.fact927) (dec_false fact1240) (dec_false Shared01.fact923) (dec_false Shared01.fact920) (dec_true Shared01.fact925) (dec_true Shared01.fact930) (dec_true Shared01.fact914)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, Shared01.fact936, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257, fact1258, fact1259, fact1260, fact1261, fact1262, fact1263⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_true fact1245) (dec_true fact1246) (dec_true fact1247) (dec_false fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_false fact1255) (dec_false fact1256) (dec_false fact1257) (dec_false fact1258) (dec_false fact1259) (dec_false fact1260) (dec_true fact1261) (dec_true fact1262) (dec_true fact1263)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1264, realises892⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1265, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1265) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_true fact1272) (dec_true fact1273) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_false fact1281) (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_false fact1286) (dec_false fact1287) (dec_true fact1288) (dec_true fact1289) (dec_true fact1290)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1291, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1292, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1292) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_false fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_true fact1304) (dec_false fact1305) (dec_true fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_true fact1314) (dec_true fact1315)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1316, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1317, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1317) (dec_false fact1319) (dec_false fact1320) (dec_false fact1321) (dec_true fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_false fact1326) (dec_false fact1327) (dec_false fact1328) (dec_true fact1329) (dec_false fact1330) (dec_true fact1331) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_true fact1338) (dec_true fact1339) (dec_true fact1340)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1341, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1342, fact1343, fact1344, fact1345, fact1346, fact1348, fact1347, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1342) (dec_false fact1343) (dec_false fact1344) (dec_false fact1345) (dec_true fact1346) (dec_true fact1348) (dec_true fact1347) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_true fact1353) (dec_false fact1354) (dec_true fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_false fact1361) (dec_true fact1362) (dec_true fact1363) (dec_true fact1364)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1365, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1366) (dec_false fact1367) (dec_false fact1368) (dec_false fact1369) (dec_true fact1370) (dec_true fact1371) (dec_true fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_false fact1376) (dec_true fact1377) (dec_false fact1378) (dec_true fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_true fact1386) (dec_true fact1387) (dec_true fact1388)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1389, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared01.fact243, Shared01.fact242, Shared01.fact258, Shared01.fact262, Shared01.fact255, fact5, Shared01.fact260, Shared01.fact239, Shared01.fact259, Shared01.fact238, Shared01.fact244, Shared01.fact252, Shared01.fact248, Shared01.fact251, Shared01.fact237, Shared01.fact245, Shared01.fact256, Shared01.fact263, Shared01.fact257, Shared01.fact254, fact427, fact429, Shared01.fact241⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared01.fact243) (dec_true Shared01.fact242) (dec_false Shared01.fact258) (dec_false Shared01.fact262) (dec_true Shared01.fact255) (dec_true fact5) (dec_true Shared01.fact260) (dec_false Shared01.fact239) (dec_false Shared01.fact259) (dec_false Shared01.fact238) (dec_false Shared01.fact244) (dec_true Shared01.fact252) (dec_false Shared01.fact248) (dec_true Shared01.fact251) (dec_false Shared01.fact237) (dec_false Shared01.fact245) (dec_false Shared01.fact256) (dec_false Shared01.fact263) (dec_false Shared01.fact257) (dec_false Shared01.fact254) (dec_true fact427) (dec_true fact429) (dec_true Shared01.fact241)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared01.fact261, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1390, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1390) (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_true fact1397) (dec_false fact1398) (dec_false fact1399) (dec_false fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_true fact1404) (dec_false fact1405) (dec_true fact1406) (dec_true fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_true fact1413) (dec_true fact1414) (dec_true fact1415)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1416, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1417, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1417) (dec_false fact1419) (dec_false fact1420) (dec_false fact1421) (dec_true fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_true fact1429) (dec_false fact1430) (dec_true fact1431) (dec_true fact1432) (dec_false fact1433) (dec_false fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_true fact1438) (dec_true fact1439) (dec_true fact1440)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1441, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1442, fact1443, fact1444, fact1445, fact1446, fact1449, fact1450, fact1451, fact1453, fact1455, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1442) (dec_false fact1443) (dec_false fact1444) (dec_false fact1445) (dec_true fact1446) (dec_true fact1449) (dec_true fact1450) (dec_false fact1451) (dec_false fact1453) (dec_false fact1455) (dec_false fact1457) (dec_true fact1458) (dec_false fact1459) (dec_true fact1460) (dec_true fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_false fact1465) (dec_false fact1466) (dec_true fact1467) (dec_true fact1468) (dec_true fact1470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1471, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1472, fact1473, fact1474, fact1475, fact507, fact1448, fact1447, fact1476, fact1452, fact1454, fact1456, fact515, fact519, fact521, fact523, fact525, fact527, fact1477, fact1478, fact531, fact533, fact535, fact1469⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1472) (dec_false fact1473) (dec_false fact1474) (dec_false fact1475) (dec_true fact507) (dec_true fact1448) (dec_true fact1447) (dec_false fact1476) (dec_false fact1452) (dec_false fact1454) (dec_false fact1456) (dec_true fact515) (dec_false fact519) (dec_true fact521) (dec_true fact523) (dec_false fact525) (dec_false fact527) (dec_false fact1477) (dec_false fact1478) (dec_false fact531) (dec_true fact533) (dec_true fact535) (dec_true fact1469)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact538, realises932⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1479, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1479) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_false fact1485) (dec_false fact1486) (dec_false fact1487) (dec_false fact1488) (dec_false fact1489) (dec_false fact1490) (dec_true fact1491) (dec_false fact1492) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495) (dec_false fact1496) (dec_false fact1497) (dec_false fact1498) (dec_true fact1499) (dec_true fact1500) (dec_true fact1501) (dec_true fact1502)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1503, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1504, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520, fact1521, fact1522, fact1523, fact1524, fact1525, fact1526, fact1527⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1504) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_false fact1509) (dec_false fact1510) (dec_false fact1511) (dec_false fact1512) (dec_false fact1513) (dec_false fact1514) (dec_false fact1515) (dec_true fact1516) (dec_false fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520) (dec_false fact1521) (dec_false fact1522) (dec_false fact1523) (dec_true fact1524) (dec_true fact1525) (dec_true fact1526) (dec_true fact1527)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1528, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548, fact1549, fact1550, fact1551⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_true fact1533) (dec_false fact1534) (dec_false fact1535) (dec_false fact1536) (dec_false fact1537) (dec_false fact1538) (dec_false fact1539) (dec_true fact1540) (dec_false fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_false fact1545) (dec_false fact1546) (dec_false fact1547) (dec_true fact1548) (dec_true fact1549) (dec_true fact1550) (dec_true fact1551)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1552, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573, fact1574, fact1575⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_true fact1557) (dec_false fact1558) (dec_false fact1559) (dec_false fact1560) (dec_false fact1561) (dec_false fact1562) (dec_false fact1563) (dec_true fact1564) (dec_false fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_false fact1569) (dec_false fact1570) (dec_false fact1571) (dec_true fact1572) (dec_true fact1573) (dec_true fact1574) (dec_true fact1575)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1576, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared01.fact1009, Shared01.fact1015, Shared01.fact1005, Shared01.fact1020, fact1577, fact1578, fact1579, Shared01.fact986, fact1580, Shared01.fact987, Shared01.fact989, Shared01.fact995, Shared01.fact992, Shared01.fact1006, Shared01.fact994, Shared01.fact991, Shared01.fact1007, Shared01.fact1021, Shared01.fact998, Shared01.fact996, Shared01.fact999, Shared01.fact1008, fact1581⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared01.fact1009) (dec_false Shared01.fact1015) (dec_false Shared01.fact1005) (dec_false Shared01.fact1020) (dec_true fact1577) (dec_true fact1578) (dec_true fact1579) (dec_false Shared01.fact986) (dec_true fact1580) (dec_true Shared01.fact987) (dec_true Shared01.fact989) (dec_true Shared01.fact995) (dec_false Shared01.fact992) (dec_true Shared01.fact1006) (dec_true Shared01.fact994) (dec_true Shared01.fact991) (dec_false Shared01.fact1007) (dec_false Shared01.fact1021) (dec_false Shared01.fact998) (dec_true Shared01.fact996) (dec_true Shared01.fact999) (dec_true Shared01.fact1008) (dec_true fact1581)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared01.fact1010, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared02.fact338, Shared03.fact986, Shared03.fact971, Shared03.fact991, Shared02.fact324, Shared02.fact342, Shared02.fact336, Shared03.fact946, Shared02.fact334, Shared03.fact947, Shared03.fact949, Shared03.fact960, Shared03.fact955, Shared03.fact959, Shared03.fact957, Shared03.fact951, Shared03.fact974, Shared03.fact970, Shared03.fact963, Shared03.fact976, Shared03.fact965, Shared03.fact977, Shared02.fact318⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared02.fact338) (dec_false Shared03.fact986) (dec_false Shared03.fact971) (dec_false Shared03.fact991) (dec_true Shared02.fact324) (dec_true Shared02.fact342) (dec_true Shared02.fact336) (dec_true Shared03.fact946) (dec_true Shared02.fact334) (dec_true Shared03.fact947) (dec_true Shared03.fact949) (dec_true Shared03.fact960) (dec_false Shared03.fact955) (dec_true Shared03.fact959) (dec_true Shared03.fact957) (dec_true Shared03.fact951) (dec_false Shared03.fact974) (dec_false Shared03.fact970) (dec_false Shared03.fact963) (dec_true Shared03.fact976) (dec_true Shared03.fact965) (dec_true Shared03.fact977) (dec_true Shared02.fact318)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact981, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1582, fact1583, fact1585, fact1589, fact1590, fact1584, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597, fact1598, fact1599, fact1600, fact1601, fact1604, fact1605, fact1606, fact1607, fact1608, fact1609⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1582) (dec_false fact1583) (dec_false fact1585) (dec_false fact1589) (dec_true fact1590) (dec_false fact1584) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_false fact1594) (dec_false fact1595) (dec_true fact1596) (dec_true fact1597) (dec_true fact1598) (dec_true fact1599) (dec_true fact1600) (dec_false fact1601) (dec_false fact1604) (dec_false fact1605) (dec_true fact1606) (dec_true fact1607) (dec_true fact1608) (dec_true fact1609)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1610, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1611, fact1623, fact1625, fact1628, fact1629, fact1624, fact1630, fact1631, fact1632, fact1633, fact1634, fact1635, fact1636, fact1637, fact1638, fact1639, fact1640, fact1642, fact1643, fact1644, fact1645, fact1646, fact1647⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1611) (dec_false fact1623) (dec_false fact1625) (dec_false fact1628) (dec_true fact1629) (dec_false fact1624) (dec_false fact1630) (dec_false fact1631) (dec_false fact1632) (dec_false fact1633) (dec_false fact1634) (dec_true fact1635) (dec_true fact1636) (dec_true fact1637) (dec_true fact1638) (dec_true fact1639) (dec_false fact1640) (dec_false fact1642) (dec_false fact1643) (dec_true fact1644) (dec_true fact1645) (dec_true fact1646) (dec_true fact1647)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1648, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1649, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1659, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665, fact1666, fact1667, fact1668, fact1669, fact1670, fact1671, fact1672⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1649) (dec_false fact1651) (dec_false fact1652) (dec_false fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_false fact1657) (dec_true fact1658) (dec_true fact1659) (dec_true fact1660) (dec_true fact1661) (dec_true fact1662) (dec_true fact1663) (dec_true fact1664) (dec_true fact1665) (dec_false fact1666) (dec_false fact1667) (dec_false fact1668) (dec_true fact1669) (dec_true fact1670) (dec_true fact1671) (dec_true fact1672)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1673, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690, fact1691, fact1692, fact1693, fact1694, fact1695, fact1696⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1674) (dec_false fact1675) (dec_false fact1676) (dec_false fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683) (dec_true fact1684) (dec_true fact1685) (dec_true fact1686) (dec_true fact1687) (dec_true fact1688) (dec_true fact1689) (dec_false fact1690) (dec_false fact1691) (dec_false fact1692) (dec_true fact1693) (dec_true fact1694) (dec_true fact1695) (dec_true fact1696)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1697, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
