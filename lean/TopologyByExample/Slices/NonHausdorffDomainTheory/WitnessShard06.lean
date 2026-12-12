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
private noncomputable abbrev sp0 := TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private noncomputable abbrev sp3 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp4 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp5 := TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp6 := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp7 := TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp8 := (TopologyByExample.LineWithOrigins Bool) ⊕ (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))
private noncomputable abbrev sp9 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp10 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp11 := (TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp12 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp13 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp14 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp15 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp17 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp19 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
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
private noncomputable abbrev sp37 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp38 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp39 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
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
private noncomputable abbrev sp63 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp64 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp65 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp66 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp67 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp68 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp69 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp8) :=
  propLogic64 _ _ _ Shared03.fact449 Shared03.fact730 («conditional_rule.sum-t-d» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp8)) :=
  propLogic30 _ _ _ Shared03.fact709 («conditional_rule.sum-t1» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact464 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp8)) :=
  propLogic26 _ _ _ Shared03.fact468 («conditional_rule.sum-t2» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp8) :=
  propLogic64 _ _ _ Shared03.fact461 Shared03.fact700 («conditional_rule.sum-d-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp8) :=
  propLogic64 _ _ _ Shared03.fact469 Shared03.fact733 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic30 _ _ _ Shared03.fact729 («conditional_rule.sum-sober» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic26 _ _ _ Shared03.fact445 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact465 («conditional_rule.sum-scott» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact444 («conditional_rule.sum-b-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact450 («conditional_rule.sum-c-space» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp8)) :=
  propLogic30 _ _ _ Shared03.fact697 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(CompactSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact454 («conditional_rule.sum-compact» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(LocallyCompactSpace (sp8)) :=
  propLogic30 _ _ _ Shared03.fact712 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(PrespectralSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact443 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact451 («conditional_rule.sum-coherent» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact462 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp8)) :=
  propLogic26 _ _ _ Shared03.fact470 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(Finite (sp8)) :=
  propLogic26 _ _ _ Shared03.fact463 («conditional_rule.sum-finite» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Countable (sp8)) :=
  propLogic26 _ _ _ Shared03.fact460 («conditional_rule.sum-countable» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(FirstCountableTopology (sp8)) :=
  propLogic30 _ _ _ Shared03.fact706 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(SecondCountableTopology (sp8)) :=
  propLogic30 _ _ _ Shared03.fact728 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(BaireSpace (sp8)) :=
  propLogic30 _ _ _ Shared03.fact681 («conditional_rule.sum-baire» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : T0Space (sp8) :=
  propLogic64 _ _ _ Shared03.fact467 Shared03.fact731 («conditional_rule.sum-t0» (X := (sp69)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty (sp69) := by
  have h52 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h52
  have h53 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h52
    exact (inferInstance))
  let : Nonempty Bool := h53
  have h51 : Nonempty (sp69) := (by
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
  have _h54 : Nonempty (sp69) := condition24
  have _h56 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic71 _ _ _ Shared03.fact464 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp21)) :=
  propLogic25 _ _ _ fact26 («conditional_rule.sum-kc-space» (X := (sp68)) (Y := (sp51)))
private theorem fact28 : ¬(T2Space (sp51)) :=
  have _h61 : Nonempty (sp69) := condition24
  have _h62 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic26 _ _ _ Shared03.fact468 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact29 : ¬(T2Space (sp21)) :=
  propLogic25 _ _ _ fact28 («conditional_rule.sum-t2» (X := (sp68)) (Y := (sp51)))
private theorem fact30 : TopologyByExample.SoberSpace (sp68) :=
  propLogic53 _ _ _ _ _ _ _ _ _ _ Shared03.fact805 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact31 : LocallyCompactSpace (sp68) :=
  propLogic35 _ _ _ fact30 Shared03.fact1308 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp68)))
private theorem fact32 : LocallyCompactSpace (sp51) :=
  propLogic6 _ _ _ Shared03.fact457 Shared03.fact205 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact33 : LocallyCompactSpace (sp21) :=
  propLogic28 _ _ _ fact31 fact32 («conditional_rule.sum-locally-compact» (X := (sp68)) (Y := (sp51)))
private theorem fact34 : ¬(ZeroDimensionalSpace (sp21)) :=
  propLogic19 _ _ _ Shared03.fact1295 («conditional_rule.sum-zero-dimensional» (X := (sp68)) (Y := (sp51)))
private theorem fact35 : ¬(BaireSpace (sp51)) :=
  have _h77 : Nonempty (sp69) := condition24
  have _h78 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic70 _ _ _ _ _ _ _ Shared03.fact547 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact36 : ¬(BaireSpace (sp21)) :=
  propLogic25 _ _ _ fact35 («conditional_rule.sum-baire» (X := (sp68)) (Y := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition37 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h84 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h84
private theorem fact38 : ¬(TopologyByExample.KCSpace (sp43)) :=
  have _h83 : Nonempty (sp69) := condition24
  have _h85 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition37
  propLogic78 _ _ _ Shared03.fact839 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact39 : ¬(TopologyByExample.KCSpace (sp17)) :=
  propLogic63 _ _ _ fact38 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact40 : ¬(T2Space (sp43)) :=
  have _h90 : Nonempty (sp69) := condition24
  have _h91 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition37
  propLogic25 _ _ _ Shared03.fact849 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact41 : ¬(T2Space (sp17)) :=
  propLogic63 _ _ _ fact40 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact42 : LocallyCompactSpace (sp43) :=
  propLogic38 _ _ _ Shared03.fact457 Shared03.fact108 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact43 : LocallyCompactSpace (sp17) :=
  propLogic62 _ _ _ Shared03.fact1516 fact42 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact44 : ¬(ZeroDimensionalSpace (sp43)) :=
  have _h100 : Nonempty (sp69) := condition24
  have _h101 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition37
  propLogic25 _ _ _ Shared03.fact853 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact45 : ¬(ZeroDimensionalSpace (sp17)) :=
  propLogic63 _ _ _ fact44 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact46 : ¬(BaireSpace (sp43)) :=
  have _h106 : Nonempty (sp69) := condition24
  have _h107 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition37
  propLogic91 _ _ _ _ _ _ _ Shared03.fact608 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact47 : ¬(BaireSpace (sp17)) :=
  propLogic63 _ _ _ fact46 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp43)))
private theorem fact48 : TopologyByExample.TDSpace (sp43) :=
  propLogic38 _ _ _ Shared03.fact449 Shared03.fact626 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact49 : T1Space (sp43) :=
  propLogic38 _ _ _ Shared03.fact448 Shared03.fact159 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp69)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact50 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact51 : T1Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact52 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact53 : TopologyByExample.TDSpace (sp63) :=
  propLogic64 _ _ _ Shared02.fact54 fact52 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact54 : T1Space (sp63) :=
  propLogic64 _ _ _ Shared02.fact53 fact51 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact55 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact56 : TopologyByExample.KCSpace (sp63) :=
  propLogic64 _ _ _ Shared02.fact39 fact55 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact57 : T2Space (sp63) :=
  propLogic64 _ _ _ Shared02.fact38 fact50 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact58 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact59 : TopologyByExample.DSpace (sp63) :=
  propLogic64 _ _ _ Shared02.fact50 fact58 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact60 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic0 _ _ fact55 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact61 : TopologyByExample.WellFilteredSpace (sp63) :=
  propLogic64 _ _ _ Shared02.fact49 fact60 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact62 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact50 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact63 : TopologyByExample.SoberSpace (sp63) :=
  propLogic64 _ _ _ Shared02.fact47 fact62 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact64 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic26 _ _ _ Shared02.fact28 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact65 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact55 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact66 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact32 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact67 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact31 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact68 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact48 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact69 : ¬(CompactSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact44 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact70 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact45 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact71 : ¬(PrespectralSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact46 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact72 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact55 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact73 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic64 _ _ _ Shared02.fact40 fact72 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact74 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic26 _ _ _ Shared02.fact52 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact75 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact76 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact75 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact77 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact76 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact78 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic13 _ _ fact77 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact79 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic30 _ _ _ fact78 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact80 : ¬(Finite (sp63)) :=
  propLogic26 _ _ _ Shared02.fact51 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact81 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact82 : Countable (sp63) :=
  propLogic64 _ _ _ Shared02.fact29 fact81 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact83 : ¬(FirstCountableTopology (sp63)) :=
  propLogic26 _ _ _ Shared02.fact27 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact84 : ¬(SecondCountableTopology (sp63)) :=
  propLogic26 _ _ _ Shared02.fact30 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact85 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact86 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic57 _ _ _ _ fact81 fact51 fact85 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition87 : Nonempty TopologyByExample.KirchSpace := by
  have h182 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h182
private theorem fact88 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h183 : Nonempty TopologyByExample.KirchSpace := condition87
  propLogic2 _ _ fact86 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact89 : ¬(BaireSpace (sp63)) :=
  propLogic30 _ _ _ fact88 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact90 : T0Space TopologyByExample.KirchSpace :=
  propLogic1 _ _ fact51 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact91 : T0Space (sp63) :=
  propLogic64 _ _ _ Shared02.fact36 fact90 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact92 : TopologyByExample.TDSpace (sp34) :=
  propLogic62 _ _ _ Shared03.fact490 Shared03.fact1045 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact93 : ¬(T1Space (sp34)) :=
  propLogic63 _ _ _ Shared03.fact1048 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact94 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic63 _ _ _ Shared03.fact1037 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact95 : ¬(T2Space (sp34)) :=
  propLogic63 _ _ _ Shared03.fact1050 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact96 : TopologyByExample.DSpace (sp34) :=
  propLogic62 _ _ _ Shared03.fact499 Shared03.fact1030 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact97 : ¬(TopologyByExample.WellFilteredSpace (sp34)) :=
  propLogic63 _ _ _ Shared03.fact1051 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact98 : ¬(TopologyByExample.SoberSpace (sp34)) :=
  propLogic63 _ _ _ Shared03.fact1044 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact99 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic61 _ _ _ Shared03.fact477 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact100 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact503 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact101 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact484 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact102 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact491 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact103 : TopologyByExample.CoreCompactSpace (sp34) :=
  propLogic62 _ _ _ Shared03.fact495 Shared03.fact1028 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact104 : ¬(CompactSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact493 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact105 : LocallyCompactSpace (sp34) :=
  propLogic62 _ _ _ Shared03.fact494 Shared03.fact1038 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact106 : ¬(PrespectralSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact483 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact107 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic63 _ _ _ Shared03.fact1026 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact108 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact502 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact109 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic61 _ _ _ Shared03.fact482 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact110 : ¬(Finite (sp34)) :=
  propLogic61 _ _ _ Shared03.fact500 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact111 : ¬(Countable (sp34)) :=
  propLogic61 _ _ _ Shared03.fact498 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact112 : FirstCountableTopology (sp34) :=
  propLogic62 _ _ _ Shared03.fact501 Shared03.fact1035 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact113 : ¬(SecondCountableTopology (sp34)) :=
  propLogic61 _ _ _ Shared03.fact504 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact114 : ¬(BaireSpace (sp34)) :=
  propLogic63 _ _ _ Shared03.fact1024 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact115 : T0Space (sp34) :=
  propLogic62 _ _ _ Shared03.fact506 Shared03.fact1046 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))
private theorem fact116 : TopologyByExample.TDSpace (sp38) :=
  propLogic62 _ _ _ Shared03.fact490 Shared03.fact1008 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact117 : T1Space (sp38) :=
  propLogic62 _ _ _ Shared03.fact473 Shared03.fact1011 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact118 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic63 _ _ _ Shared03.fact997 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact119 : ¬(T2Space (sp38)) :=
  propLogic63 _ _ _ Shared03.fact1013 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact120 : TopologyByExample.DSpace (sp38) :=
  propLogic62 _ _ _ Shared03.fact499 Shared03.fact988 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact121 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic63 _ _ _ Shared03.fact1014 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact122 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic63 _ _ _ Shared03.fact1006 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact123 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic61 _ _ _ Shared03.fact477 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact124 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact503 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact125 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact484 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact126 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact491 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact127 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic62 _ _ _ Shared03.fact495 Shared03.fact984 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact128 : ¬(CompactSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact493 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact129 : LocallyCompactSpace (sp38) :=
  propLogic62 _ _ _ Shared03.fact494 Shared03.fact998 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact130 : ¬(PrespectralSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact483 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact131 : ¬(TopologyByExample.CoherentSpace (sp38)) :=
  propLogic63 _ _ _ Shared03.fact975 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact132 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact502 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact133 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic61 _ _ _ Shared03.fact482 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact134 : ¬(Finite (sp38)) :=
  propLogic61 _ _ _ Shared03.fact500 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact135 : ¬(Countable (sp38)) :=
  propLogic61 _ _ _ Shared03.fact498 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact136 : FirstCountableTopology (sp38) :=
  propLogic62 _ _ _ Shared03.fact501 Shared03.fact995 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact137 : ¬(SecondCountableTopology (sp38)) :=
  propLogic61 _ _ _ Shared03.fact504 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact138 : ¬(BaireSpace (sp38)) :=
  propLogic63 _ _ _ Shared03.fact973 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact139 : T0Space (sp38) :=
  propLogic62 _ _ _ Shared03.fact506 Shared03.fact1010 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact140 : ¬(TopologyByExample.TDSpace (sp42)) :=
  propLogic63 _ _ _ Shared03.fact1485 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact141 : ¬(T1Space (sp42)) :=
  propLogic63 _ _ _ Shared00.fact891 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact142 : ¬(TopologyByExample.KCSpace (sp42)) :=
  propLogic63 _ _ _ Shared00.fact887 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact143 : ¬(T2Space (sp42)) :=
  propLogic63 _ _ _ Shared00.fact893 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact144 : TopologyByExample.DSpace (sp42) :=
  propLogic62 _ _ _ Shared03.fact499 Shared03.fact1464 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact145 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic63 _ _ _ Shared03.fact1492 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact146 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic63 _ _ _ Shared03.fact1483 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact147 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic61 _ _ _ Shared03.fact477 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact148 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact503 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact149 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact484 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact150 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact491 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact151 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic62 _ _ _ Shared03.fact495 Shared00.fact883 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact152 : ¬(CompactSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact493 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact153 : LocallyCompactSpace (sp42) :=
  propLogic62 _ _ _ Shared03.fact494 Shared00.fact888 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact154 : ¬(PrespectralSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact483 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact155 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic62 _ _ _ Shared03.fact492 Shared02.fact899 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact156 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact502 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp42)) :=
  propLogic61 _ _ _ Shared03.fact482 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact158 : ¬(Finite (sp42)) :=
  propLogic61 _ _ _ Shared03.fact500 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact159 : ¬(Countable (sp42)) :=
  propLogic61 _ _ _ Shared03.fact498 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact160 : FirstCountableTopology (sp42) :=
  propLogic62 _ _ _ Shared03.fact501 Shared03.fact1471 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact161 : ¬(SecondCountableTopology (sp42)) :=
  propLogic61 _ _ _ Shared03.fact504 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact162 : ¬(BaireSpace (sp42)) :=
  propLogic63 _ _ _ Shared03.fact1432 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact163 : T0Space (sp42) :=
  propLogic62 _ _ _ Shared03.fact506 Shared03.fact1490 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact164 : TopologyByExample.TDSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact490 Shared00.fact548 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact165 : ¬(T1Space (sp47)) :=
  propLogic30 _ _ _ Shared00.fact551 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact166 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic30 _ _ _ Shared00.fact541 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact167 : ¬(T2Space (sp47)) :=
  propLogic30 _ _ _ Shared00.fact552 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact168 : TopologyByExample.DSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact499 Shared00.fact533 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact169 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic30 _ _ _ Shared00.fact553 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact170 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic30 _ _ _ Shared00.fact547 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact171 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic26 _ _ _ Shared03.fact477 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact172 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic26 _ _ _ Shared03.fact503 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact173 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic26 _ _ _ Shared03.fact484 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact174 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic26 _ _ _ Shared03.fact491 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact175 : TopologyByExample.CoreCompactSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact495 Shared00.fact531 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact176 : ¬(CompactSpace (sp47)) :=
  propLogic26 _ _ _ Shared03.fact493 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact177 : LocallyCompactSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact494 Shared00.fact542 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact178 : ¬(PrespectralSpace (sp47)) :=
  propLogic26 _ _ _ Shared03.fact483 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact179 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic64 _ _ _ Shared03.fact492 Shared00.fact526 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic26 _ _ _ Shared03.fact502 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic26 _ _ _ Shared03.fact482 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact182 : ¬(Finite (sp47)) :=
  propLogic26 _ _ _ Shared03.fact500 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact183 : ¬(Countable (sp47)) :=
  propLogic26 _ _ _ Shared03.fact498 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact184 : FirstCountableTopology (sp47) :=
  propLogic64 _ _ _ Shared03.fact501 Shared00.fact540 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact185 : ¬(SecondCountableTopology (sp47)) :=
  propLogic26 _ _ _ Shared03.fact504 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact186 : ¬(BaireSpace (sp47)) :=
  propLogic30 _ _ _ Shared00.fact522 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact187 : T0Space (sp47) :=
  propLogic64 _ _ _ Shared03.fact506 Shared00.fact550 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact188 : TopologyByExample.TDSpace (sp67) :=
  propLogic28 _ _ _ Shared03.fact490 Shared03.fact1007 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact189 : T1Space (sp67) :=
  propLogic28 _ _ _ Shared03.fact473 Shared03.fact969 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact190 : ¬(TopologyByExample.KCSpace (sp67)) :=
  propLogic25 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact191 : ¬(T2Space (sp67)) :=
  propLogic25 _ _ _ Shared03.fact1049 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact192 : TopologyByExample.DSpace (sp67) :=
  propLogic28 _ _ _ Shared03.fact499 Shared03.fact987 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact193 : ¬(TopologyByExample.WellFilteredSpace (sp67)) :=
  propLogic25 _ _ _ Shared03.fact1004 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact194 : ¬(TopologyByExample.SoberSpace (sp67)) :=
  propLogic25 _ _ _ Shared03.fact1005 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact195 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic25 _ _ _ Shared03.fact1019 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact196 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic25 _ _ _ Shared03.fact1041 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact197 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic25 _ _ _ Shared03.fact1022 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact198 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic25 _ _ _ Shared03.fact1021 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact199 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic28 _ _ _ Shared03.fact495 Shared03.fact983 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact200 : ¬(CompactSpace (sp67)) :=
  propLogic19 _ _ _ Shared03.fact493 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact201 : LocallyCompactSpace (sp67) :=
  propLogic28 _ _ _ Shared03.fact494 Shared03.fact982 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact202 : ¬(PrespectralSpace (sp67)) :=
  propLogic19 _ _ _ Shared03.fact483 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact203 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic28 _ _ _ Shared03.fact492 Shared02.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact204 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic19 _ _ _ Shared03.fact502 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact205 : ¬(ZeroDimensionalSpace (sp67)) :=
  propLogic25 _ _ _ Shared03.fact1053 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact206 : ¬(Finite (sp67)) :=
  propLogic25 _ _ _ Shared03.fact1033 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact207 : ¬(Countable (sp67)) :=
  propLogic19 _ _ _ Shared03.fact498 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact208 : FirstCountableTopology (sp67) :=
  propLogic28 _ _ _ Shared03.fact501 Shared03.fact992 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact209 : ¬(SecondCountableTopology (sp67)) :=
  propLogic19 _ _ _ Shared03.fact504 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact210 : ¬(BaireSpace (sp67)) :=
  propLogic25 _ _ _ Shared03.fact972 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact211 : T0Space (sp67) :=
  propLogic28 _ _ _ Shared03.fact506 Shared03.fact1009 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact212 : TopologyByExample.TDSpace (sp48) :=
  propLogic29 _ _ fact188 («conditional_rule.open-extension-t-d» (X := (sp67)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition213 : Nonempty TopologyByExample.LongRay := by
  have h434 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h434
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition214 : Nonempty (sp67) := by
  have h435 : Nonempty TopologyByExample.LongRay := condition213
  let : Nonempty TopologyByExample.LongRay := h435
  have h433 : Nonempty (sp67) := inferInstance
  exact h433
private theorem fact215 : ¬(T1Space (sp48)) :=
  have _h436 : Nonempty (sp67) := condition214
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp67)))
private theorem fact216 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h439 : Nonempty (sp67) := condition214
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp67)))
private theorem fact217 : ¬(T2Space (sp48)) :=
  have _h442 : Nonempty (sp67) := condition214
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp67)))
private theorem fact218 : TopologyByExample.DSpace (sp48) :=
  propLogic29 _ _ fact192 («conditional_rule.open-extension-d-space» (X := (sp67)))
private theorem fact219 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic23 _ _ fact193 («conditional_rule.open-extension-well-filtered» (X := (sp67)))
private theorem fact220 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic23 _ _ fact194 («conditional_rule.open-extension-sober» (X := (sp67)))
private theorem fact221 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic23 _ _ fact195 («conditional_rule.open-extension-alexandrov» (X := (sp67)))
private theorem fact222 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic23 _ _ fact196 («conditional_rule.open-extension-scott» (X := (sp67)))
private theorem fact223 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic23 _ _ fact197 («conditional_rule.open-extension-b-space» (X := (sp67)))
private theorem fact224 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic23 _ _ fact198 («conditional_rule.open-extension-c-space» (X := (sp67)))
private theorem fact225 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic29 _ _ fact199 («conditional_rule.open-extension-core-compact» (X := (sp67)))
private theorem fact226 : CompactSpace (sp48) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp67)))
private theorem fact227 : LocallyCompactSpace (sp48) :=
  propLogic29 _ _ fact201 («conditional_rule.open-extension-locally-compact» (X := (sp67)))
private theorem fact228 : ¬(PrespectralSpace (sp48)) :=
  propLogic23 _ _ fact202 («conditional_rule.open-extension-compact-open-basis» (X := (sp67)))
private theorem fact229 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic29 _ _ fact203 («conditional_rule.open-extension-coherent» (X := (sp67)))
private theorem fact230 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic23 _ _ fact204 («conditional_rule.open-extension-noetherian» (X := (sp67)))
private theorem fact231 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h471 : Nonempty (sp67) := condition214
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact232 : ¬(Finite (sp48)) :=
  propLogic23 _ _ fact206 («conditional_rule.open-extension-finite» (X := (sp67)))
private theorem fact233 : ¬(Countable (sp48)) :=
  propLogic23 _ _ fact207 («conditional_rule.open-extension-countable» (X := (sp67)))
private theorem fact234 : FirstCountableTopology (sp48) :=
  propLogic29 _ _ fact208 («conditional_rule.open-extension-first-countable» (X := (sp67)))
private theorem fact235 : ¬(SecondCountableTopology (sp48)) :=
  propLogic23 _ _ fact209 («conditional_rule.open-extension-second-countable» (X := (sp67)))
private theorem fact236 : ¬(BaireSpace (sp48)) :=
  propLogic23 _ _ fact210 («conditional_rule.open-extension-baire» (X := (sp67)))
private theorem fact237 : T0Space (sp48) :=
  propLogic29 _ _ fact211 («conditional_rule.open-extension-t0» (X := (sp67)))
private theorem fact238 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h486 : Nonempty (sp69) := condition24
  have _h487 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic26 _ _ _ Shared03.fact445 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact239 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h490 : Nonempty (sp69) := condition24
  have _h491 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic39 _ _ _ _ _ Shared03.fact465 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact240 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h494 : Nonempty (sp69) := condition24
  have _h495 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic26 _ _ _ Shared03.fact444 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact241 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h498 : Nonempty (sp69) := condition24
  have _h499 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic26 _ _ _ Shared03.fact450 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact242 : ¬(PrespectralSpace (sp51)) :=
  have _h502 : Nonempty (sp69) := condition24
  have _h503 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic26 _ _ _ Shared03.fact443 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact243 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h506 : Nonempty (sp69) := condition24
  have _h507 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic26 _ _ _ Shared03.fact462 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact244 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h510 : Nonempty (sp69) := condition24
  have _h511 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic26 _ _ _ Shared03.fact470 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact245 : ¬(Finite (sp51)) :=
  have _h514 : Nonempty (sp69) := condition24
  have _h515 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic26 _ _ _ Shared03.fact463 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact246 : ¬(Countable (sp51)) :=
  have _h518 : Nonempty (sp69) := condition24
  have _h519 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic26 _ _ _ Shared03.fact460 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact247 : FirstCountableTopology (sp69) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact248 : FirstCountableTopology (sp51) :=
  propLogic6 _ _ _ fact247 Shared03.fact554 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact249 : SecondCountableTopology (sp69) :=
  have h526 : Finite Bool := inferInstance
  let : Finite Bool := h526
  have h527 : Countable Bool := (by
    let I := Bool
    let h_finite := h526
    exact (inferInstance))
  let : Countable Bool := h527
  (by
    let I := Bool
    let h_finite := h526
    let h_countable := h527
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact250 : SecondCountableTopology (sp51) :=
  propLogic6 _ _ _ fact249 Shared03.fact557 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp69)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact251 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic63 _ _ _ Shared03.fact1485 («conditional_rule.sum-t-d» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact252 : ¬(T1Space (sp29)) :=
  propLogic63 _ _ _ Shared00.fact891 («conditional_rule.sum-t1» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact253 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic61 _ _ _ Shared03.fact464 («conditional_rule.sum-kc-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact254 : ¬(T2Space (sp29)) :=
  propLogic61 _ _ _ Shared03.fact468 («conditional_rule.sum-t2» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact255 : TopologyByExample.DSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact461 Shared03.fact1464 («conditional_rule.sum-d-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact256 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic63 _ _ _ Shared03.fact1492 («conditional_rule.sum-well-filtered» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact257 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic63 _ _ _ Shared03.fact1483 («conditional_rule.sum-sober» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact258 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic61 _ _ _ Shared03.fact445 («conditional_rule.sum-alexandrov» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact259 : ¬(TopologyByExample.ScottTopologySpace (sp29)) :=
  propLogic61 _ _ _ Shared03.fact465 («conditional_rule.sum-scott» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact260 : ¬(TopologyByExample.BSpace (sp29)) :=
  propLogic61 _ _ _ Shared03.fact444 («conditional_rule.sum-b-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact261 : ¬(TopologyByExample.CSpace (sp29)) :=
  propLogic61 _ _ _ Shared03.fact450 («conditional_rule.sum-c-space» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact262 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact458 Shared00.fact883 («conditional_rule.sum-core-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact263 : ¬(CompactSpace (sp29)) :=
  propLogic61 _ _ _ Shared03.fact454 («conditional_rule.sum-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact264 : LocallyCompactSpace (sp29) :=
  propLogic62 _ _ _ Shared03.fact457 Shared00.fact888 («conditional_rule.sum-locally-compact» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact265 : ¬(PrespectralSpace (sp29)) :=
  propLogic61 _ _ _ Shared03.fact443 («conditional_rule.sum-compact-open-basis» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact266 : ¬(TopologyByExample.CoherentSpace (sp29)) :=
  propLogic61 _ _ _ Shared03.fact451 («conditional_rule.sum-coherent» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact267 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic61 _ _ _ Shared03.fact462 («conditional_rule.sum-noetherian» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic61 _ _ _ Shared03.fact470 («conditional_rule.sum-zero-dimensional» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact269 : ¬(Finite (sp29)) :=
  propLogic61 _ _ _ Shared03.fact463 («conditional_rule.sum-finite» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact270 : ¬(Countable (sp29)) :=
  propLogic61 _ _ _ Shared03.fact460 («conditional_rule.sum-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact271 : FirstCountableTopology (sp29) :=
  propLogic62 _ _ _ fact247 Shared03.fact1471 («conditional_rule.sum-first-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact272 : SecondCountableTopology (sp29) :=
  propLogic62 _ _ _ fact249 Shared03.fact1481 («conditional_rule.sum-second-countable» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact273 : ¬(BaireSpace (sp29)) :=
  propLogic63 _ _ _ Shared03.fact1432 («conditional_rule.sum-baire» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact274 : T0Space (sp29) :=
  propLogic62 _ _ _ Shared03.fact467 Shared03.fact1490 («conditional_rule.sum-t0» (X := (sp69)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact275 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact155 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact276 : ¬(T1Space (sp3)) :=
  propLogic61 _ _ _ Shared03.fact1180 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact277 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact1168 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact278 : ¬(T2Space (sp3)) :=
  propLogic61 _ _ _ Shared03.fact1182 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact279 : ¬(TopologyByExample.DSpace (sp24)) :=
  propLogic63 _ _ _ Shared01.fact470 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact280 : ¬(TopologyByExample.DSpace (sp3)) :=
  propLogic63 _ _ _ fact279 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact281 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic63 _ _ _ Shared01.fact492 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact282 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic63 _ _ _ fact281 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact283 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic63 _ _ _ Shared01.fact485 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact284 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic63 _ _ _ fact283 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact285 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic61 _ _ _ Shared03.fact170 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact286 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic63 _ _ _ Shared01.fact480 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact287 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic63 _ _ _ fact286 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact288 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic63 _ _ _ Shared01.fact459 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact289 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic63 _ _ _ fact288 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact290 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic63 _ _ _ Shared01.fact462 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact291 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic63 _ _ _ fact290 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact292 : TopologyByExample.CoreCompactSpace (sp24) :=
  propLogic62 _ _ _ Shared03.fact199 Shared01.fact467 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact293 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic62 _ _ _ Shared03.fact113 fact292 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact294 : ¬(CompactSpace (sp24)) :=
  propLogic61 _ _ _ Shared03.fact192 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact295 : ¬(CompactSpace (sp3)) :=
  propLogic63 _ _ _ fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact296 : LocallyCompactSpace (sp24) :=
  propLogic62 _ _ _ Shared03.fact198 Shared01.fact477 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact297 : LocallyCompactSpace (sp3) :=
  propLogic62 _ _ _ Shared03.fact112 fact296 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact298 : PrespectralSpace (sp24) :=
  propLogic62 _ _ _ Shared03.fact1255 Shared01.fact466 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact299 : PrespectralSpace (sp3) :=
  propLogic62 _ _ _ Shared03.fact919 fact298 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact300 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic63 _ _ _ Shared01.fact463 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact301 : ¬(TopologyByExample.CoherentSpace (sp3)) :=
  propLogic63 _ _ _ fact300 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact302 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic61 _ _ _ Shared03.fact238 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact303 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic63 _ _ _ fact302 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact304 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic61 _ _ _ Shared03.fact1187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact305 : ¬(Finite (sp3)) :=
  propLogic61 _ _ _ Shared03.fact224 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact306 : ¬(Countable (sp24)) :=
  propLogic63 _ _ _ Shared01.fact469 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact307 : ¬(Countable (sp3)) :=
  propLogic63 _ _ _ fact306 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact308 : FirstCountableTopology (sp24) :=
  propLogic62 _ _ _ Shared03.fact1261 Shared01.fact474 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact309 : FirstCountableTopology (sp3) :=
  propLogic62 _ _ _ Shared03.fact934 fact308 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact310 : SecondCountableTopology (sp24) :=
  propLogic62 _ _ _ Shared03.fact1275 Shared01.fact482 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact311 : SecondCountableTopology (sp3) :=
  propLogic62 _ _ _ Shared03.fact933 fact310 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact312 : ¬(BaireSpace (sp24)) :=
  propLogic63 _ _ _ Shared01.fact461 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : ¬(BaireSpace (sp3)) :=
  propLogic63 _ _ _ fact312 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact314 : T0Space (sp24) :=
  propLogic62 _ _ _ Shared03.fact261 Shared01.fact488 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : T0Space (sp3) :=
  propLogic62 _ _ _ Shared03.fact161 fact314 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp24)))
private theorem fact316 : TopologyByExample.TDSpace (sp24) :=
  propLogic62 _ _ _ Shared01.fact369 Shared01.fact487 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : ¬(T1Space (sp24)) :=
  propLogic61 _ _ _ Shared03.fact1282 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact318 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic61 _ _ _ Shared03.fact1267 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(T2Space (sp24)) :=
  propLogic61 _ _ _ Shared03.fact1287 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact320 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic63 _ _ _ Shared01.fact458 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic61 _ _ _ Shared03.fact1266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact322 : ¬(Finite (sp24)) :=
  propLogic61 _ _ _ Shared03.fact1259 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact323 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1485 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact324 : ¬(T1Space (sp6)) :=
  propLogic26 _ _ _ Shared00.fact891 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact325 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic26 _ _ _ Shared00.fact887 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact326 : ¬(T2Space (sp6)) :=
  propLogic26 _ _ _ Shared00.fact893 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact327 : TopologyByExample.DSpace (sp50) :=
  propLogic38 _ _ _ Shared03.fact1272 Shared03.fact836 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact328 : TopologyByExample.DSpace (sp6) :=
  propLogic64 _ _ _ Shared03.fact1464 fact327 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact329 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1492 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact330 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1483 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact331 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1428 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact332 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1478 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact333 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1430 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact334 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1434 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact335 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic38 _ _ _ Shared03.fact199 Shared03.fact833 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact336 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact883 fact335 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition337 : Nonempty TopologyByExample.KhalimskyLine := by
  have h703 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h703
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition338 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h705 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h705
private theorem fact339 : ¬(CompactSpace (sp50)) :=
  have _h704 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h706 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic19 _ _ _ Shared03.fact192 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact340 : ¬(CompactSpace (sp6)) :=
  propLogic30 _ _ _ fact339 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact341 : LocallyCompactSpace (sp50) :=
  propLogic38 _ _ _ Shared03.fact198 Shared03.fact832 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact342 : LocallyCompactSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact888 fact341 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact343 : PrespectralSpace (sp50) :=
  propLogic38 _ _ _ Shared03.fact1255 Shared03.fact830 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact344 : PrespectralSpace (sp6) :=
  propLogic64 _ _ _ Shared00.fact882 fact343 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact345 : ¬(TopologyByExample.CoherentSpace (sp50)) :=
  have _h719 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h720 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic90 _ _ _ _ _ Shared03.fact828 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact346 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic30 _ _ _ fact345 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact347 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  have _h725 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h726 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic25 _ _ _ Shared03.fact999 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact348 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic30 _ _ _ fact347 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact349 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic26 _ _ _ Shared00.fact896 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact350 : ¬(Finite (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1466 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact351 : ¬(Countable (sp50)) :=
  have _h735 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h736 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic25 _ _ _ Shared03.fact985 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact352 : ¬(Countable (sp6)) :=
  propLogic30 _ _ _ fact351 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact353 : FirstCountableTopology (sp50) :=
  propLogic38 _ _ _ Shared03.fact1261 Shared03.fact994 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact354 : FirstCountableTopology (sp6) :=
  propLogic64 _ _ _ Shared03.fact1471 fact353 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact355 : SecondCountableTopology (sp50) :=
  propLogic38 _ _ _ Shared03.fact1275 Shared03.fact993 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact356 : SecondCountableTopology (sp6) :=
  propLogic64 _ _ _ Shared03.fact1481 fact355 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact357 : ¬(BaireSpace (sp6)) :=
  propLogic26 _ _ _ Shared03.fact1432 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact358 : T0Space (sp50) :=
  propLogic38 _ _ _ Shared03.fact261 Shared03.fact845 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact359 : T0Space (sp6) :=
  propLogic64 _ _ _ Shared03.fact1490 fact358 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp50)))
private theorem fact360 : TopologyByExample.TDSpace (sp32) :=
  propLogic62 _ _ _ Shared01.fact369 Shared03.fact1008 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact361 : ¬(T1Space (sp32)) :=
  propLogic61 _ _ _ Shared03.fact1282 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact362 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic61 _ _ _ Shared03.fact1267 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact363 : ¬(T2Space (sp32)) :=
  propLogic61 _ _ _ Shared03.fact1287 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact364 : TopologyByExample.DSpace (sp32) :=
  propLogic62 _ _ _ Shared03.fact1272 Shared03.fact988 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact365 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic63 _ _ _ Shared03.fact1014 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact366 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic63 _ _ _ Shared03.fact1006 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact367 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic63 _ _ _ Shared03.fact964 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact368 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic63 _ _ _ Shared03.fact1002 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact369 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic63 _ _ _ Shared03.fact967 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact370 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic63 _ _ _ Shared03.fact974 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact371 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic62 _ _ _ Shared03.fact199 Shared03.fact984 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact372 : ¬(CompactSpace (sp32)) :=
  propLogic61 _ _ _ Shared03.fact192 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact373 : LocallyCompactSpace (sp32) :=
  propLogic62 _ _ _ Shared03.fact198 Shared03.fact998 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact374 : PrespectralSpace (sp32) :=
  propLogic62 _ _ _ Shared03.fact1255 Shared03.fact981 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact375 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic63 _ _ _ Shared03.fact975 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact376 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic61 _ _ _ Shared03.fact238 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact377 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic61 _ _ _ Shared03.fact1266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact378 : ¬(Finite (sp32)) :=
  propLogic61 _ _ _ Shared03.fact1259 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact379 : ¬(Countable (sp32)) :=
  propLogic63 _ _ _ Shared03.fact986 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact380 : FirstCountableTopology (sp32) :=
  propLogic62 _ _ _ Shared03.fact1261 Shared03.fact995 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact381 : SecondCountableTopology (sp32) :=
  propLogic62 _ _ _ Shared03.fact1275 Shared03.fact1003 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact382 : ¬(BaireSpace (sp32)) :=
  propLogic63 _ _ _ Shared03.fact973 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact383 : T0Space (sp32) :=
  propLogic62 _ _ _ Shared03.fact261 Shared03.fact1010 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact384 : TopologyByExample.TDSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact438 Shared03.fact560 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact385 : ¬(T1Space (sp61)) :=
  propLogic30 _ _ _ Shared03.fact561 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact386 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact555 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact387 : ¬(T2Space (sp61)) :=
  propLogic30 _ _ _ Shared03.fact562 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact388 : ¬(TopologyByExample.DSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact219 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact389 : ¬(TopologyByExample.WellFilteredSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact558 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact390 : ¬(TopologyByExample.SoberSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact559 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact391 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic26 _ _ _ Shared03.fact411 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact392 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic26 _ _ _ Shared03.fact439 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact393 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic26 _ _ _ Shared03.fact417 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact394 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic26 _ _ _ Shared03.fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact395 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic26 _ _ _ Shared03.fact428 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact396 : ¬(CompactSpace (sp61)) :=
  propLogic26 _ _ _ Shared03.fact423 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact397 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic26 _ _ _ Shared03.fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact398 : ¬(PrespectralSpace (sp61)) :=
  propLogic26 _ _ _ Shared03.fact424 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact399 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic64 _ _ _ Shared03.fact420 Shared03.fact550 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact400 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic26 _ _ _ Shared03.fact437 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact401 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic26 _ _ _ Shared03.fact442 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact402 : ¬(Finite (sp61)) :=
  propLogic26 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact403 : ¬(Countable (sp61)) :=
  propLogic26 _ _ _ Shared03.fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact404 : FirstCountableTopology (sp61) :=
  propLogic64 _ _ _ Shared03.fact436 Shared03.fact554 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact405 : SecondCountableTopology (sp61) :=
  propLogic64 _ _ _ Shared03.fact435 Shared03.fact557 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact406 : ¬(BaireSpace (sp61)) :=
  propLogic30 _ _ _ Shared03.fact547 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact407 : T0Space (sp61) :=
  propLogic64 _ _ _ Shared03.fact440 Shared03.fact264 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact408 : ¬(T1Space (sp40)) :=
  propLogic63 _ _ _ Shared00.fact891 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact409 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic63 _ _ _ Shared00.fact887 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact410 : ¬(T2Space (sp40)) :=
  propLogic63 _ _ _ Shared00.fact893 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact411 : ¬(CompactSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact423 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact412 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic61 _ _ _ Shared03.fact442 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact413 : ¬(BaireSpace (sp40)) :=
  propLogic63 _ _ _ Shared03.fact1432 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact414 : TopologyByExample.TDSpace (sp36) :=
  propLogic29 _ _ fact384 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition415 : Nonempty (sp61) := by
  have h865 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h865
  have h864 : Nonempty (sp61) := inferInstance
  exact h864
private theorem fact416 : ¬(T1Space (sp36)) :=
  have _h866 : Nonempty (sp61) := condition415
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact417 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h869 : Nonempty (sp61) := condition415
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact418 : ¬(T2Space (sp36)) :=
  have _h872 : Nonempty (sp61) := condition415
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact419 : ¬(TopologyByExample.DSpace (sp36)) :=
  propLogic23 _ _ fact388 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact420 : ¬(TopologyByExample.WellFilteredSpace (sp36)) :=
  propLogic23 _ _ fact389 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact421 : ¬(TopologyByExample.SoberSpace (sp36)) :=
  propLogic23 _ _ fact390 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact422 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic23 _ _ fact391 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact423 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic23 _ _ fact392 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact424 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic23 _ _ fact393 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact425 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic23 _ _ fact394 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact426 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic23 _ _ fact395 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact427 : CompactSpace (sp36) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact428 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic23 _ _ fact397 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact429 : ¬(PrespectralSpace (sp36)) :=
  propLogic23 _ _ fact398 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact430 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic29 _ _ fact399 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact431 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic23 _ _ fact400 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact432 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h901 : Nonempty (sp61) := condition415
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact433 : ¬(Finite (sp36)) :=
  propLogic23 _ _ fact402 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact434 : ¬(Countable (sp36)) :=
  propLogic23 _ _ fact403 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact435 : FirstCountableTopology (sp36) :=
  propLogic29 _ _ fact404 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact436 : SecondCountableTopology (sp36) :=
  propLogic29 _ _ fact405 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact437 : ¬(BaireSpace (sp36)) :=
  propLogic23 _ _ fact406 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact438 : T0Space (sp36) :=
  propLogic29 _ _ fact407 («conditional_rule.open-extension-t0» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition439 : Nonempty (CofiniteTopology ℕ) := by
  have h919 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h919
  have h918 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h919
    exact (inferInstance))
  exact h918
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition440 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h921 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h921
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition441 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h920 : Nonempty (CofiniteTopology ℕ) := condition439
  let : Nonempty (CofiniteTopology ℕ) := h920
  have h922 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  let : Nonempty TopologyByExample.NatTopScottSpace := h922
  have h917 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h917
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition442 : Nonempty (sp40) := by
  have h923 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition441
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h923
  have h916 : Nonempty (sp40) := inferInstance
  exact h916
private theorem fact443 : ¬(T1Space (sp19)) :=
  have _h924 : Nonempty (sp40) := condition442
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp40)))
private theorem fact444 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h927 : Nonempty (sp40) := condition442
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp40)))
private theorem fact445 : ¬(T2Space (sp19)) :=
  have _h930 : Nonempty (sp40) := condition442
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp40)))
private theorem fact446 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h933 : Nonempty (sp40) := condition442
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact447 : ¬(BaireSpace (sp19)) :=
  propLogic23 _ _ fact413 («conditional_rule.open-extension-baire» (X := (sp40)))
private theorem fact448 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact449 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h940 : Nonempty TopologyByExample.KirchSpace := condition87
  propLogic13 _ _ fact85 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact450 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic31 _ _ _ fact448 fact449 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact451 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic3 _ _ _ fact51 fact450 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact452 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic7 _ _ _ fact52 fact451 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (TopologyByExample.KirchSpace)))
private theorem fact453 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic34 _ _ _ fact50 fact76 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact454 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact453 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact455 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact454 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact456 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact455 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact457 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic42 _ _ _ fact62 fact454 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact458 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact459 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic126 _ _ _ _ fact458 fact50 fact76 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact460 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact459 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact461 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic2 _ _ fact454 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact462 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic13 _ _ fact460 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact463 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic127 _ _ _ fact85 fact449 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact464 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic3 _ _ _ fact90 fact463 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact465 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic40 _ _ _ fact81 fact458 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact466 : ¬(TopologyByExample.TDSpace (sp11)) :=
  propLogic61 _ _ _ Shared03.fact155 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact467 : ¬(T1Space (sp11)) :=
  propLogic61 _ _ _ Shared03.fact1180 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact468 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic61 _ _ _ Shared03.fact1168 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact469 : ¬(T2Space (sp11)) :=
  propLogic61 _ _ _ Shared03.fact1182 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact470 : ¬(TopologyByExample.DSpace (sp39)) :=
  propLogic63 _ _ _ Shared02.fact1117 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact471 : ¬(TopologyByExample.DSpace (sp11)) :=
  propLogic63 _ _ _ fact470 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact472 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic63 _ _ _ Shared02.fact1135 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact473 : ¬(TopologyByExample.WellFilteredSpace (sp11)) :=
  propLogic63 _ _ _ fact472 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact474 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic63 _ _ _ Shared02.fact1130 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact475 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic63 _ _ _ fact474 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact476 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic61 _ _ _ Shared03.fact170 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact477 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic63 _ _ _ Shared02.fact1126 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact478 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic63 _ _ _ fact477 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact479 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic63 _ _ _ Shared02.fact1098 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact480 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic63 _ _ _ fact479 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact481 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic63 _ _ _ Shared02.fact1100 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact482 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic63 _ _ _ fact481 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact483 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic62 _ _ _ Shared03.fact199 Shared02.fact1113 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact484 : TopologyByExample.CoreCompactSpace (sp11) :=
  propLogic62 _ _ _ Shared03.fact113 fact483 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact485 : ¬(CompactSpace (sp39)) :=
  propLogic61 _ _ _ Shared03.fact192 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact486 : ¬(CompactSpace (sp11)) :=
  propLogic63 _ _ _ fact485 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact487 : LocallyCompactSpace (sp39) :=
  propLogic62 _ _ _ Shared03.fact198 Shared02.fact1123 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact488 : LocallyCompactSpace (sp11) :=
  propLogic62 _ _ _ Shared03.fact112 fact487 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact489 : PrespectralSpace (sp39) :=
  propLogic62 _ _ _ Shared03.fact1255 Shared02.fact1109 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact490 : PrespectralSpace (sp11) :=
  propLogic62 _ _ _ Shared03.fact919 fact489 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact491 : TopologyByExample.CoherentSpace (sp39) :=
  propLogic62 _ _ _ Shared02.fact954 Shared02.fact1103 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact492 : TopologyByExample.CoherentSpace (sp11) :=
  propLogic62 _ _ _ Shared03.fact1340 fact491 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact493 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic61 _ _ _ Shared03.fact238 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact494 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic63 _ _ _ fact493 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact495 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic61 _ _ _ Shared03.fact1187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact496 : ¬(Finite (sp11)) :=
  propLogic61 _ _ _ Shared03.fact224 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact497 : Countable (sp39) :=
  propLogic62 _ _ _ Shared03.fact211 Shared02.fact1115 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact498 : Countable (sp11) :=
  propLogic62 _ _ _ Shared03.fact121 fact497 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact499 : FirstCountableTopology (sp39) :=
  propLogic62 _ _ _ Shared03.fact1261 Shared02.fact1121 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact500 : FirstCountableTopology (sp11) :=
  propLogic62 _ _ _ Shared03.fact934 fact499 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact501 : SecondCountableTopology (sp39) :=
  propLogic62 _ _ _ Shared03.fact1275 Shared02.fact1128 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact502 : SecondCountableTopology (sp11) :=
  propLogic62 _ _ _ Shared03.fact933 fact501 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact503 : ¬(BaireSpace (sp39)) :=
  propLogic63 _ _ _ Shared01.fact613 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact504 : ¬(BaireSpace (sp11)) :=
  propLogic63 _ _ _ fact503 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact505 : T0Space (sp39) :=
  propLogic62 _ _ _ Shared03.fact261 Shared02.fact1133 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact506 : T0Space (sp11) :=
  propLogic62 _ _ _ Shared03.fact161 fact505 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp39)))
private theorem fact507 : TopologyByExample.TDSpace (sp39) :=
  propLogic62 _ _ _ Shared01.fact369 Shared01.fact636 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact508 : ¬(T1Space (sp39)) :=
  propLogic61 _ _ _ Shared03.fact1282 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact509 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic61 _ _ _ Shared03.fact1267 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact510 : ¬(T2Space (sp39)) :=
  propLogic61 _ _ _ Shared03.fact1287 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact511 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic63 _ _ _ Shared01.fact601 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact512 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic61 _ _ _ Shared03.fact1266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact513 : ¬(Finite (sp39)) :=
  propLogic61 _ _ _ Shared03.fact1259 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact514 : ¬(TopologyByExample.TDSpace (sp37)) :=
  propLogic63 _ _ _ Shared03.fact1485 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact515 : ¬(T1Space (sp37)) :=
  propLogic61 _ _ _ Shared03.fact1282 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact516 : ¬(TopologyByExample.KCSpace (sp37)) :=
  propLogic61 _ _ _ Shared03.fact1267 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact517 : ¬(T2Space (sp37)) :=
  propLogic61 _ _ _ Shared03.fact1287 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact518 : TopologyByExample.DSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact1272 Shared03.fact1464 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact519 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic63 _ _ _ Shared03.fact1492 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact520 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic63 _ _ _ Shared03.fact1483 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact521 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic63 _ _ _ Shared03.fact1428 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact522 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic63 _ _ _ Shared03.fact1478 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact523 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic63 _ _ _ Shared03.fact1430 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact524 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic63 _ _ _ Shared03.fact1434 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact525 : TopologyByExample.CoreCompactSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact199 Shared00.fact883 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact526 : ¬(CompactSpace (sp37)) :=
  propLogic61 _ _ _ Shared03.fact192 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact527 : LocallyCompactSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact198 Shared00.fact888 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact528 : PrespectralSpace (sp37) :=
  propLogic62 _ _ _ Shared03.fact1255 Shared00.fact882 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact529 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic62 _ _ _ Shared02.fact954 Shared02.fact899 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact530 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic61 _ _ _ Shared03.fact238 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact531 : ¬(ZeroDimensionalSpace (sp37)) :=
  propLogic61 _ _ _ Shared03.fact1266 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact532 : ¬(Finite (sp37)) :=
  propLogic61 _ _ _ Shared03.fact1259 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact533 : Countable (sp37) :=
  propLogic62 _ _ _ Shared03.fact211 Shared00.fact884 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact534 : FirstCountableTopology (sp37) :=
  propLogic62 _ _ _ Shared03.fact1261 Shared03.fact1471 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact535 : SecondCountableTopology (sp37) :=
  propLogic62 _ _ _ Shared03.fact1275 Shared03.fact1481 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact536 : ¬(BaireSpace (sp37)) :=
  propLogic63 _ _ _ Shared03.fact1432 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact537 : T0Space (sp37) :=
  propLogic62 _ _ _ Shared03.fact261 Shared03.fact1490 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact538 : TopologyByExample.TDSpace (sp66) :=
  propLogic28 _ _ _ Shared01.fact369 Shared03.fact1007 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact539 : ¬(T1Space (sp66)) :=
  propLogic19 _ _ _ Shared03.fact1282 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact540 : ¬(TopologyByExample.KCSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact1036 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact541 : ¬(T2Space (sp66)) :=
  propLogic25 _ _ _ Shared03.fact1049 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact542 : TopologyByExample.DSpace (sp66) :=
  propLogic28 _ _ _ Shared03.fact1272 Shared03.fact987 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact543 : ¬(TopologyByExample.WellFilteredSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact1004 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact544 : ¬(TopologyByExample.SoberSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact1005 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact545 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic25 _ _ _ Shared03.fact1019 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact546 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact1041 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact547 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact1022 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact548 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact1021 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact549 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic28 _ _ _ Shared03.fact199 Shared03.fact983 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact550 : ¬(CompactSpace (sp66)) :=
  propLogic19 _ _ _ Shared03.fact192 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact551 : LocallyCompactSpace (sp66) :=
  propLogic28 _ _ _ Shared03.fact198 Shared03.fact982 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact552 : PrespectralSpace (sp66) :=
  propLogic28 _ _ _ Shared03.fact1255 Shared03.fact980 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact553 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic28 _ _ _ Shared02.fact954 Shared02.fact284 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact554 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic19 _ _ _ Shared03.fact238 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact555 : ¬(ZeroDimensionalSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact1053 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact556 : ¬(Finite (sp66)) :=
  propLogic25 _ _ _ Shared03.fact1033 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact557 : Countable (sp66) :=
  propLogic28 _ _ _ Shared03.fact211 Shared03.fact968 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact558 : FirstCountableTopology (sp66) :=
  propLogic28 _ _ _ Shared03.fact1261 Shared03.fact992 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact559 : SecondCountableTopology (sp66) :=
  propLogic28 _ _ _ Shared03.fact1275 Shared03.fact991 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact560 : ¬(BaireSpace (sp66)) :=
  propLogic25 _ _ _ Shared03.fact972 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact561 : T0Space (sp66) :=
  propLogic28 _ _ _ Shared03.fact261 Shared03.fact1009 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact562 : ¬(TopologyByExample.TDSpace (sp26)) :=
  propLogic61 _ _ _ Shared03.fact155 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact563 : ¬(T1Space (sp26)) :=
  propLogic61 _ _ _ Shared03.fact1180 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact564 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic61 _ _ _ Shared03.fact1168 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact565 : ¬(T2Space (sp26)) :=
  propLogic61 _ _ _ Shared03.fact1182 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact566 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic63 _ _ _ Shared03.fact1258 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact567 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic63 _ _ _ Shared03.fact1289 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact568 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic63 _ _ _ Shared03.fact1277 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact569 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic61 _ _ _ Shared03.fact170 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact570 : TopologyByExample.ScottTopologySpace (sp26) :=
  propLogic62 _ _ _ Shared03.fact1350 Shared03.fact1274 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact571 : TopologyByExample.BSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact1254 Shared03.fact546 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact572 : TopologyByExample.BSpace (sp26) :=
  propLogic62 _ _ _ Shared03.fact110 fact571 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact573 : TopologyByExample.CSpace (sp58) :=
  propLogic64 _ _ _ Shared03.fact1271 Shared03.fact548 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact574 : TopologyByExample.CSpace (sp26) :=
  propLogic62 _ _ _ Shared03.fact111 fact573 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact575 : TopologyByExample.CoreCompactSpace (sp26) :=
  propLogic62 _ _ _ Shared03.fact113 Shared03.fact1257 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact576 : ¬(CompactSpace (sp26)) :=
  propLogic63 _ _ _ Shared03.fact1253 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact577 : LocallyCompactSpace (sp26) :=
  propLogic62 _ _ _ Shared03.fact112 Shared03.fact1269 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact578 : PrespectralSpace (sp26) :=
  propLogic62 _ _ _ Shared03.fact919 Shared03.fact1256 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact579 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic64 _ _ _ Shared02.fact954 Shared03.fact550 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact580 : TopologyByExample.CoherentSpace (sp26) :=
  propLogic62 _ _ _ Shared03.fact1340 fact579 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact581 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic63 _ _ _ Shared03.fact1270 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact582 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic61 _ _ _ Shared03.fact1187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact583 : ¬(Finite (sp26)) :=
  propLogic61 _ _ _ Shared03.fact224 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact584 : Countable (sp58) :=
  propLogic64 _ _ _ Shared03.fact211 Shared03.fact214 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact585 : Countable (sp26) :=
  propLogic62 _ _ _ Shared03.fact121 fact584 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact586 : FirstCountableTopology (sp26) :=
  propLogic62 _ _ _ Shared03.fact934 Shared03.fact1262 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact587 : SecondCountableTopology (sp26) :=
  propLogic62 _ _ _ Shared03.fact933 Shared03.fact1276 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact588 : ¬(BaireSpace (sp26)) :=
  propLogic63 _ _ _ Shared03.fact1252 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact589 : T0Space (sp26) :=
  propLogic62 _ _ _ Shared03.fact161 Shared03.fact1278 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp58)))
private theorem fact590 : TopologyByExample.TDSpace (sp58) :=
  propLogic64 _ _ _ Shared01.fact369 Shared03.fact560 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact591 : AlexandrovDiscrete (sp58) :=
  propLogic64 _ _ _ Shared03.fact197 Shared03.fact204 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact592 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic23 _ _ fact514 («conditional_rule.open-extension-t-d» (X := (sp37)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition593 : Nonempty (sp37) := by
  have h1226 : Nonempty TopologyByExample.KhalimskyLine := condition337
  let : Nonempty TopologyByExample.KhalimskyLine := h1226
  have h1225 : Nonempty (sp37) := inferInstance
  exact h1225
private theorem fact594 : ¬(T1Space (sp14)) :=
  have _h1227 : Nonempty (sp37) := condition593
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp37)))
private theorem fact595 : ¬(TopologyByExample.KCSpace (sp14)) :=
  have _h1230 : Nonempty (sp37) := condition593
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp37)))
private theorem fact596 : ¬(T2Space (sp14)) :=
  have _h1233 : Nonempty (sp37) := condition593
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp37)))
private theorem fact597 : TopologyByExample.DSpace (sp14) :=
  propLogic29 _ _ fact518 («conditional_rule.open-extension-d-space» (X := (sp37)))
private theorem fact598 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic23 _ _ fact519 («conditional_rule.open-extension-well-filtered» (X := (sp37)))
private theorem fact599 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic23 _ _ fact520 («conditional_rule.open-extension-sober» (X := (sp37)))
private theorem fact600 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic23 _ _ fact521 («conditional_rule.open-extension-alexandrov» (X := (sp37)))
private theorem fact601 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic23 _ _ fact522 («conditional_rule.open-extension-scott» (X := (sp37)))
private theorem fact602 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic23 _ _ fact523 («conditional_rule.open-extension-b-space» (X := (sp37)))
private theorem fact603 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic23 _ _ fact524 («conditional_rule.open-extension-c-space» (X := (sp37)))
private theorem fact604 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic29 _ _ fact525 («conditional_rule.open-extension-core-compact» (X := (sp37)))
private theorem fact605 : CompactSpace (sp14) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp37)))
private theorem fact606 : LocallyCompactSpace (sp14) :=
  propLogic29 _ _ fact527 («conditional_rule.open-extension-locally-compact» (X := (sp37)))
private theorem fact607 : PrespectralSpace (sp14) :=
  propLogic29 _ _ fact528 («conditional_rule.open-extension-compact-open-basis» (X := (sp37)))
private theorem fact608 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic29 _ _ fact529 («conditional_rule.open-extension-coherent» (X := (sp37)))
private theorem fact609 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic23 _ _ fact530 («conditional_rule.open-extension-noetherian» (X := (sp37)))
private theorem fact610 : ¬(ZeroDimensionalSpace (sp14)) :=
  have _h1262 : Nonempty (sp37) := condition593
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact611 : ¬(Finite (sp14)) :=
  propLogic23 _ _ fact532 («conditional_rule.open-extension-finite» (X := (sp37)))
private theorem fact612 : Countable (sp14) :=
  propLogic29 _ _ fact533 («conditional_rule.open-extension-countable» (X := (sp37)))
private theorem fact613 : FirstCountableTopology (sp14) :=
  propLogic29 _ _ fact534 («conditional_rule.open-extension-first-countable» (X := (sp37)))
private theorem fact614 : SecondCountableTopology (sp14) :=
  propLogic29 _ _ fact535 («conditional_rule.open-extension-second-countable» (X := (sp37)))
private theorem fact615 : ¬(BaireSpace (sp14)) :=
  propLogic23 _ _ fact536 («conditional_rule.open-extension-baire» (X := (sp37)))
private theorem fact616 : T0Space (sp14) :=
  propLogic29 _ _ fact537 («conditional_rule.open-extension-t0» (X := (sp37)))
private theorem fact617 : TopologyByExample.TDSpace (sp44) :=
  propLogic29 _ _ fact538 («conditional_rule.open-extension-t-d» (X := (sp66)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition618 : Nonempty (sp66) := by
  have h1280 : Nonempty TopologyByExample.KhalimskyLine := condition337
  let : Nonempty TopologyByExample.KhalimskyLine := h1280
  have h1279 : Nonempty (sp66) := inferInstance
  exact h1279
private theorem fact619 : ¬(T1Space (sp44)) :=
  have _h1281 : Nonempty (sp66) := condition618
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp66)))
private theorem fact620 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h1284 : Nonempty (sp66) := condition618
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp66)))
private theorem fact621 : ¬(T2Space (sp44)) :=
  have _h1287 : Nonempty (sp66) := condition618
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp66)))
private theorem fact622 : TopologyByExample.DSpace (sp44) :=
  propLogic29 _ _ fact542 («conditional_rule.open-extension-d-space» (X := (sp66)))
private theorem fact623 : ¬(TopologyByExample.WellFilteredSpace (sp44)) :=
  propLogic23 _ _ fact543 («conditional_rule.open-extension-well-filtered» (X := (sp66)))
private theorem fact624 : ¬(TopologyByExample.SoberSpace (sp44)) :=
  propLogic23 _ _ fact544 («conditional_rule.open-extension-sober» (X := (sp66)))
private theorem fact625 : ¬(AlexandrovDiscrete (sp44)) :=
  propLogic23 _ _ fact545 («conditional_rule.open-extension-alexandrov» (X := (sp66)))
private theorem fact626 : ¬(TopologyByExample.ScottTopologySpace (sp44)) :=
  propLogic23 _ _ fact546 («conditional_rule.open-extension-scott» (X := (sp66)))
private theorem fact627 : ¬(TopologyByExample.BSpace (sp44)) :=
  propLogic23 _ _ fact547 («conditional_rule.open-extension-b-space» (X := (sp66)))
private theorem fact628 : ¬(TopologyByExample.CSpace (sp44)) :=
  propLogic23 _ _ fact548 («conditional_rule.open-extension-c-space» (X := (sp66)))
private theorem fact629 : TopologyByExample.CoreCompactSpace (sp44) :=
  propLogic29 _ _ fact549 («conditional_rule.open-extension-core-compact» (X := (sp66)))
private theorem fact630 : CompactSpace (sp44) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp66)))
private theorem fact631 : LocallyCompactSpace (sp44) :=
  propLogic29 _ _ fact551 («conditional_rule.open-extension-locally-compact» (X := (sp66)))
private theorem fact632 : PrespectralSpace (sp44) :=
  propLogic29 _ _ fact552 («conditional_rule.open-extension-compact-open-basis» (X := (sp66)))
private theorem fact633 : TopologyByExample.CoherentSpace (sp44) :=
  propLogic29 _ _ fact553 («conditional_rule.open-extension-coherent» (X := (sp66)))
private theorem fact634 : ¬(TopologicalSpace.NoetherianSpace (sp44)) :=
  propLogic23 _ _ fact554 («conditional_rule.open-extension-noetherian» (X := (sp66)))
private theorem fact635 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h1316 : Nonempty (sp66) := condition618
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact636 : ¬(Finite (sp44)) :=
  propLogic23 _ _ fact556 («conditional_rule.open-extension-finite» (X := (sp66)))
private theorem fact637 : Countable (sp44) :=
  propLogic29 _ _ fact557 («conditional_rule.open-extension-countable» (X := (sp66)))
private theorem fact638 : FirstCountableTopology (sp44) :=
  propLogic29 _ _ fact558 («conditional_rule.open-extension-first-countable» (X := (sp66)))
private theorem fact639 : SecondCountableTopology (sp44) :=
  propLogic29 _ _ fact559 («conditional_rule.open-extension-second-countable» (X := (sp66)))
private theorem fact640 : ¬(BaireSpace (sp44)) :=
  propLogic23 _ _ fact560 («conditional_rule.open-extension-baire» (X := (sp66)))
private theorem fact641 : T0Space (sp44) :=
  propLogic29 _ _ fact561 («conditional_rule.open-extension-t0» (X := (sp66)))
private theorem fact642 : ¬(TopologyByExample.TDSpace (sp5)) :=
  propLogic23 _ _ fact562 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition643 : Nonempty (sp26) := by
  have h1334 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  let : Nonempty TopologyByExample.NatTopScottSpace := h1334
  have h1333 : Nonempty (sp26) := inferInstance
  exact h1333
private theorem fact644 : ¬(T1Space (sp5)) :=
  have _h1335 : Nonempty (sp26) := condition643
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact645 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1338 : Nonempty (sp26) := condition643
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact646 : ¬(T2Space (sp5)) :=
  have _h1341 : Nonempty (sp26) := condition643
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact647 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic23 _ _ fact566 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact648 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic23 _ _ fact567 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact649 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic23 _ _ fact568 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact650 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic23 _ _ fact569 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact651 : TopologyByExample.ScottTopologySpace (sp5) :=
  propLogic29 _ _ fact570 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact652 : TopologyByExample.BSpace (sp5) :=
  propLogic29 _ _ fact572 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact653 : TopologyByExample.CSpace (sp5) :=
  propLogic29 _ _ fact574 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact654 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic29 _ _ fact575 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact655 : CompactSpace (sp5) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact656 : LocallyCompactSpace (sp5) :=
  propLogic29 _ _ fact577 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact657 : PrespectralSpace (sp5) :=
  propLogic29 _ _ fact578 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact658 : TopologyByExample.CoherentSpace (sp5) :=
  propLogic29 _ _ fact580 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact659 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic23 _ _ fact581 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact660 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1370 : Nonempty (sp26) := condition643
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact661 : ¬(Finite (sp5)) :=
  propLogic23 _ _ fact583 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact662 : Countable (sp5) :=
  propLogic29 _ _ fact585 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact663 : FirstCountableTopology (sp5) :=
  propLogic29 _ _ fact586 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact664 : SecondCountableTopology (sp5) :=
  propLogic29 _ _ fact587 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact665 : ¬(BaireSpace (sp5)) :=
  propLogic23 _ _ fact588 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact666 : T0Space (sp5) :=
  propLogic29 _ _ fact589 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact667 : TopologyByExample.TDSpace (sp30) :=
  propLogic29 _ _ fact590 («conditional_rule.open-extension-t-d» (X := (sp58)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition668 : Nonempty (sp58) := by
  have h1388 : Nonempty TopologyByExample.KhalimskyLine := condition337
  let : Nonempty TopologyByExample.KhalimskyLine := h1388
  have h1387 : Nonempty (sp58) := inferInstance
  exact h1387
private theorem fact669 : ¬(T1Space (sp30)) :=
  have _h1389 : Nonempty (sp58) := condition668
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp58)))
private theorem fact670 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h1392 : Nonempty (sp58) := condition668
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp58)))
private theorem fact671 : ¬(T2Space (sp30)) :=
  have _h1395 : Nonempty (sp58) := condition668
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp58)))
private theorem fact672 : ¬(TopologyByExample.DSpace (sp30)) :=
  propLogic23 _ _ Shared03.fact1258 («conditional_rule.open-extension-d-space» (X := (sp58)))
private theorem fact673 : ¬(TopologyByExample.WellFilteredSpace (sp30)) :=
  propLogic23 _ _ Shared03.fact1289 («conditional_rule.open-extension-well-filtered» (X := (sp58)))
private theorem fact674 : ¬(TopologyByExample.SoberSpace (sp30)) :=
  propLogic23 _ _ Shared03.fact1277 («conditional_rule.open-extension-sober» (X := (sp58)))
private theorem fact675 : AlexandrovDiscrete (sp30) :=
  propLogic29 _ _ fact591 («conditional_rule.open-extension-alexandrov» (X := (sp58)))
private theorem fact676 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic29 _ _ Shared03.fact1274 («conditional_rule.open-extension-scott» (X := (sp58)))
private theorem fact677 : TopologyByExample.BSpace (sp30) :=
  propLogic29 _ _ fact571 («conditional_rule.open-extension-b-space» (X := (sp58)))
private theorem fact678 : TopologyByExample.CSpace (sp30) :=
  propLogic29 _ _ fact573 («conditional_rule.open-extension-c-space» (X := (sp58)))
private theorem fact679 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic29 _ _ Shared03.fact1257 («conditional_rule.open-extension-core-compact» (X := (sp58)))
private theorem fact680 : CompactSpace (sp30) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp58)))
private theorem fact681 : LocallyCompactSpace (sp30) :=
  propLogic29 _ _ Shared03.fact1269 («conditional_rule.open-extension-locally-compact» (X := (sp58)))
private theorem fact682 : PrespectralSpace (sp30) :=
  propLogic29 _ _ Shared03.fact1256 («conditional_rule.open-extension-compact-open-basis» (X := (sp58)))
private theorem fact683 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic29 _ _ fact579 («conditional_rule.open-extension-coherent» (X := (sp58)))
private theorem fact684 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic23 _ _ Shared03.fact1270 («conditional_rule.open-extension-noetherian» (X := (sp58)))
private theorem fact685 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h1424 : Nonempty (sp58) := condition668
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp58)))
private theorem fact686 : ¬(Finite (sp30)) :=
  propLogic23 _ _ Shared03.fact1260 («conditional_rule.open-extension-finite» (X := (sp58)))
private theorem fact687 : Countable (sp30) :=
  propLogic29 _ _ fact584 («conditional_rule.open-extension-countable» (X := (sp58)))
private theorem fact688 : FirstCountableTopology (sp30) :=
  propLogic29 _ _ Shared03.fact1262 («conditional_rule.open-extension-first-countable» (X := (sp58)))
private theorem fact689 : SecondCountableTopology (sp30) :=
  propLogic29 _ _ Shared03.fact1276 («conditional_rule.open-extension-second-countable» (X := (sp58)))
private theorem fact690 : ¬(BaireSpace (sp30)) :=
  propLogic23 _ _ Shared03.fact1252 («conditional_rule.open-extension-baire» (X := (sp58)))
private theorem fact691 : T0Space (sp30) :=
  propLogic29 _ _ Shared03.fact1278 («conditional_rule.open-extension-t0» (X := (sp58)))
private theorem fact692 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp21)) :=
  propLogic29 _ _ fact33 («conditional_rule.closed-extension-locally-compact» (X := (sp21)))
private theorem fact693 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp17)) :=
  propLogic29 _ _ fact43 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition694 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1444 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1444
private theorem fact695 : ¬(TopologyByExample.TDSpace (sp52)) :=
  have _h1443 : Nonempty (sp69) := condition24
  have _h1445 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic30 _ _ _ Shared03.fact1531 («conditional_rule.product-t-d» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact696 : ¬(T1Space (sp52)) :=
  have _h1448 : Nonempty (sp69) := condition24
  have _h1449 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic30 _ _ _ Shared03.fact1534 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact697 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h1452 : Nonempty (sp69) := condition24
  have _h1453 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic71 _ _ _ Shared03.fact464 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact698 : ¬(T2Space (sp52)) :=
  have _h1456 : Nonempty (sp69) := condition24
  have _h1457 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic26 _ _ _ Shared03.fact468 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact699 : TopologyByExample.DSpace (sp52) :=
  propLogic6 _ _ _ Shared03.fact461 Shared03.fact1523 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact700 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic6 _ _ _ Shared03.fact469 Shared03.fact1522 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact701 : TopologyByExample.SoberSpace (sp52) :=
  propLogic6 _ _ _ Shared03.fact466 Shared03.fact1521 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact702 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h1466 : Nonempty (sp69) := condition24
  have _h1467 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic26 _ _ _ Shared03.fact445 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact703 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h1470 : Nonempty (sp69) := condition24
  have _h1471 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic39 _ _ _ _ _ Shared03.fact465 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact704 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h1474 : Nonempty (sp69) := condition24
  have _h1475 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic26 _ _ _ Shared03.fact444 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact705 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h1478 : Nonempty (sp69) := condition24
  have _h1479 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic26 _ _ _ Shared03.fact450 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact706 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic6 _ _ _ Shared03.fact458 Shared03.fact1517 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact707 : ¬(CompactSpace (sp52)) :=
  have _h1484 : Nonempty (sp69) := condition24
  have _h1485 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic26 _ _ _ Shared03.fact454 («conditional_rule.product-compact» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact708 : LocallyCompactSpace (sp52) :=
  propLogic6 _ _ _ Shared03.fact457 Shared03.fact1516 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact709 : ¬(PrespectralSpace (sp52)) :=
  have _h1490 : Nonempty (sp69) := condition24
  have _h1491 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic26 _ _ _ Shared03.fact443 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact710 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h1494 : Nonempty (sp69) := condition24
  have _h1495 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic24 _ _ _ _ _ Shared03.fact451 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact711 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h1498 : Nonempty (sp69) := condition24
  have _h1499 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic26 _ _ _ Shared03.fact462 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact712 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h1502 : Nonempty (sp69) := condition24
  have _h1503 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic26 _ _ _ Shared03.fact470 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact713 : ¬(Finite (sp52)) :=
  have _h1506 : Nonempty (sp69) := condition24
  have _h1507 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic26 _ _ _ Shared03.fact463 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact714 : ¬(Countable (sp52)) :=
  have _h1510 : Nonempty (sp69) := condition24
  have _h1511 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic26 _ _ _ Shared03.fact460 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact715 : ¬(FirstCountableTopology (sp52)) :=
  have _h1514 : Nonempty (sp69) := condition24
  propLogic12 _ _ Shared02.fact629 («conditional_rule.product-first-countable-second-factor» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact716 : ¬(SecondCountableTopology (sp52)) :=
  have _h1517 : Nonempty (sp69) := condition24
  propLogic12 _ _ Shared02.fact729 («conditional_rule.product-second-countable-second-factor» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact717 : BaireSpace (sp52) :=
  have _h1520 : Nonempty (sp69) := condition24
  have _h1521 : Nonempty TopologyByExample.SpecRealSpace := condition694
  propLogic73 _ _ _ _ _ _ _ Shared03.fact447 Shared03.fact1516 Shared03.fact1522 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact718 : T0Space (sp52) :=
  propLogic6 _ _ _ Shared03.fact467 Shared03.fact1520 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact719 : TopologyByExample.TDSpace (sp45) :=
  propLogic6 _ _ _ Shared03.fact1300 Shared03.fact886 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition720 : Nonempty (sp68) := by
  have h1528 : Nonempty (sp68) := inferInstance
  exact h1528
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition721 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1530 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1530
private theorem fact722 : ¬(T1Space (sp45)) :=
  have _h1529 : Nonempty (sp68) := condition720
  have _h1531 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic30 _ _ _ Shared03.fact1047 («conditional_rule.product-t1» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact723 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1534 : Nonempty (sp68) := condition720
  have _h1535 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic80 _ _ _ Shared02.fact408 («conditional_rule.product-kc-space-factors» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact724 : ¬(T2Space (sp45)) :=
  have _h1538 : Nonempty (sp68) := condition720
  have _h1539 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic30 _ _ _ Shared02.fact415 («conditional_rule.product-t2» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact725 : TopologyByExample.DSpace (sp68) :=
  propLogic1 _ _ Shared03.fact1299 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp68)))
private theorem fact726 : TopologyByExample.DSpace (sp45) :=
  propLogic6 _ _ _ fact725 Shared03.fact860 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact727 : TopologyByExample.WellFilteredSpace (sp68) :=
  propLogic55 _ _ _ _ _ _ _ _ _ _ Shared03.fact805 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact728 : TopologyByExample.WellFilteredSpace (sp45) :=
  propLogic6 _ _ _ fact727 Shared03.fact862 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact729 : TopologyByExample.SoberSpace (sp45) :=
  propLogic6 _ _ _ fact30 Shared03.fact861 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact730 : ¬(AlexandrovDiscrete (sp45)) :=
  have _h1552 : Nonempty (sp68) := condition720
  have _h1553 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact1292 («conditional_rule.product-alexandrov» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact731 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  have _h1556 : Nonempty (sp68) := condition720
  have _h1557 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic39 _ _ _ _ _ Shared03.fact1321 («conditional_rule.product-scott-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact732 : ¬(TopologyByExample.BSpace (sp45)) :=
  have _h1560 : Nonempty (sp68) := condition720
  have _h1561 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact1297 («conditional_rule.product-b-space» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact733 : ¬(TopologyByExample.CSpace (sp45)) :=
  have _h1564 : Nonempty (sp68) := condition720
  have _h1565 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact1301 («conditional_rule.product-c-space» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact734 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic6 _ _ _ Shared03.fact1308 Shared03.fact202 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact735 : CompactSpace (sp68) :=
  propLogic15 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact736 : CompactSpace (sp45) :=
  propLogic6 _ _ _ fact735 Shared03.fact867 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact737 : LocallyCompactSpace (sp45) :=
  propLogic6 _ _ _ fact31 Shared03.fact201 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact738 : ¬(PrespectralSpace (sp45)) :=
  have _h1576 : Nonempty (sp68) := condition720
  have _h1577 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact1296 («conditional_rule.product-compact-open-basis» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact739 : ¬(TopologyByExample.CoherentSpace (sp45)) :=
  have _h1580 : Nonempty (sp68) := condition720
  have _h1581 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic84 _ _ _ _ _ Shared03.fact183 («conditional_rule.product-coherent-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact740 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  have _h1584 : Nonempty (sp68) := condition720
  have _h1585 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact1319 («conditional_rule.product-noetherian» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact741 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1588 : Nonempty (sp68) := condition720
  have _h1589 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact1295 («conditional_rule.product-zero-dimensional» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact742 : ¬(Finite (sp45)) :=
  have _h1592 : Nonempty (sp68) := condition720
  have _h1593 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact1315 («conditional_rule.product-finite» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact743 : ¬(Countable (sp45)) :=
  have _h1596 : Nonempty (sp68) := condition720
  have _h1597 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact1311 («conditional_rule.product-countable» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact744 : ¬(FirstCountableTopology (sp45)) :=
  have _h1600 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic12 _ _ Shared03.fact1317 («conditional_rule.product-first-countable-first-factor» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact745 : ¬(SecondCountableTopology (sp45)) :=
  have _h1603 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic12 _ _ Shared03.fact1323 («conditional_rule.product-second-countable-first-factor» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact746 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic6 _ _ _ Shared03.fact807 Shared03.fact806 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact747 : BaireSpace (sp68) :=
  propLogic49 _ _ fact746 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact748 : BaireSpace (sp45) :=
  have _h1610 : Nonempty (sp68) := condition720
  have _h1611 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic73 _ _ _ _ _ _ _ fact747 Shared03.fact201 Shared03.fact862 («conditional_rule.product-baire-transfers» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact749 : T0Space (sp45) :=
  propLogic6 _ _ _ Shared03.fact1329 Shared03.fact262 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp68)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact750 : TopologyByExample.TDSpace (sp56) :=
  propLogic29 _ _ Shared03.fact1300 («conditional_rule.open-extension-t-d» (X := (sp68)))
private theorem fact751 : ¬(T1Space (sp56)) :=
  have _h1618 : Nonempty (sp68) := condition720
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact752 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h1621 : Nonempty (sp68) := condition720
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact753 : ¬(T2Space (sp56)) :=
  have _h1624 : Nonempty (sp68) := condition720
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact754 : TopologyByExample.DSpace (sp56) :=
  propLogic29 _ _ fact725 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact755 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic29 _ _ fact727 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact756 : TopologyByExample.SoberSpace (sp56) :=
  propLogic29 _ _ fact30 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact757 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic23 _ _ Shared03.fact1292 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact758 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic23 _ _ Shared03.fact1321 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact759 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic23 _ _ Shared03.fact1297 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact760 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic23 _ _ Shared03.fact1301 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact761 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic29 _ _ Shared03.fact1308 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact762 : CompactSpace (sp56) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact763 : LocallyCompactSpace (sp56) :=
  propLogic29 _ _ fact31 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact764 : ¬(PrespectralSpace (sp56)) :=
  propLogic23 _ _ Shared03.fact1296 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact765 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic50 _ _ _ _ _ _ _ _ _ _ Shared03.fact805 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact766 : TopologyByExample.CoherentSpace (sp56) :=
  propLogic29 _ _ fact765 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact767 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic23 _ _ Shared03.fact1319 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact768 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h1655 : Nonempty (sp68) := condition720
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact769 : ¬(Finite (sp56)) :=
  propLogic23 _ _ Shared03.fact1315 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact770 : ¬(Countable (sp56)) :=
  propLogic23 _ _ Shared03.fact1311 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact771 : ¬(FirstCountableTopology (sp56)) :=
  propLogic23 _ _ Shared03.fact1317 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact772 : ¬(SecondCountableTopology (sp56)) :=
  propLogic23 _ _ Shared03.fact1323 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact773 : BaireSpace (sp56) :=
  propLogic29 _ _ fact747 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact774 : T0Space (sp56) :=
  propLogic29 _ _ Shared03.fact1329 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact775 : T2Space (sp68) :=
  propLogic110 _ _ _ Shared03.fact805 Shared03.fact806 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact776 : TopologyByExample.TDSpace (sp13) :=
  propLogic29 _ _ fact116 («conditional_rule.closed-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition777 : Nonempty (sp38) := by
  have h1675 : Nonempty TopologyByExample.LongRay := condition213
  let : Nonempty TopologyByExample.LongRay := h1675
  have h1674 : Nonempty (sp38) := inferInstance
  exact h1674
private theorem fact778 : ¬(T1Space (sp13)) :=
  have _h1676 : Nonempty (sp38) := condition777
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact779 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h1679 : Nonempty (sp38) := condition777
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact780 : ¬(T2Space (sp13)) :=
  have _h1682 : Nonempty (sp38) := condition777
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact781 : TopologyByExample.DSpace (sp13) :=
  propLogic29 _ _ fact120 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact782 : ¬(TopologyByExample.WellFilteredSpace (sp13)) :=
  propLogic23 _ _ fact121 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact783 : ¬(TopologyByExample.SoberSpace (sp13)) :=
  propLogic23 _ _ fact122 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact784 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic20 _ _ fact123 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact785 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic33 _ _ _ fact124 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact786 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic23 _ _ fact125 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact787 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic23 _ _ fact126 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact788 : TopologyByExample.CoreCompactSpace (sp13) :=
  propLogic29 _ _ fact127 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact789 : ¬(CompactSpace (sp13)) :=
  propLogic23 _ _ fact128 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact790 : LocallyCompactSpace (sp13) :=
  propLogic29 _ _ fact129 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact791 : ¬(PrespectralSpace (sp13)) :=
  propLogic23 _ _ fact130 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact792 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic23 _ _ fact131 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact793 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic23 _ _ fact132 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact794 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h1711 : Nonempty (sp38) := condition777
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact795 : ¬(Finite (sp13)) :=
  propLogic23 _ _ fact134 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact796 : ¬(Countable (sp13)) :=
  propLogic23 _ _ fact135 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact797 : FirstCountableTopology (sp13) :=
  propLogic29 _ _ fact136 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact798 : ¬(SecondCountableTopology (sp13)) :=
  propLogic23 _ _ fact137 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact799 : BaireSpace (sp13) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact800 : T0Space (sp13) :=
  propLogic29 _ _ fact139 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact801 : TopologyByExample.TDSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact490 Shared03.fact886 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact802 : ¬(T1Space (sp53)) :=
  have _h1728 : Nonempty TopologyByExample.LongRay := condition213
  have _h1729 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic30 _ _ _ Shared03.fact1047 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact803 : ¬(TopologyByExample.KCSpace (sp53)) :=
  have _h1732 : Nonempty TopologyByExample.LongRay := condition213
  have _h1733 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic80 _ _ _ Shared02.fact408 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact804 : ¬(T2Space (sp53)) :=
  have _h1736 : Nonempty TopologyByExample.LongRay := condition213
  have _h1737 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic30 _ _ _ Shared02.fact415 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact805 : TopologyByExample.DSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact499 Shared03.fact860 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact806 : TopologyByExample.WellFilteredSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact507 Shared03.fact862 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact807 : TopologyByExample.SoberSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact505 Shared03.fact861 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact808 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h1746 : Nonempty TopologyByExample.LongRay := condition213
  have _h1747 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact477 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact809 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h1750 : Nonempty TopologyByExample.LongRay := condition213
  have _h1751 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic39 _ _ _ _ _ Shared03.fact503 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact810 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h1754 : Nonempty TopologyByExample.LongRay := condition213
  have _h1755 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact484 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact811 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h1758 : Nonempty TopologyByExample.LongRay := condition213
  have _h1759 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact491 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact812 : TopologyByExample.CoreCompactSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact495 Shared03.fact202 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact813 : ¬(CompactSpace (sp53)) :=
  have _h1764 : Nonempty TopologyByExample.LongRay := condition213
  have _h1765 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact493 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact814 : LocallyCompactSpace (sp53) :=
  propLogic6 _ _ _ Shared03.fact494 Shared03.fact201 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact815 : ¬(PrespectralSpace (sp53)) :=
  have _h1770 : Nonempty TopologyByExample.LongRay := condition213
  have _h1771 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact483 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact816 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h1774 : Nonempty TopologyByExample.LongRay := condition213
  have _h1775 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic84 _ _ _ _ _ Shared03.fact183 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact817 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h1778 : Nonempty TopologyByExample.LongRay := condition213
  have _h1779 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact502 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact818 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h1782 : Nonempty TopologyByExample.LongRay := condition213
  have _h1783 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact482 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact819 : ¬(Finite (sp53)) :=
  have _h1786 : Nonempty TopologyByExample.LongRay := condition213
  have _h1787 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact500 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact820 : ¬(Countable (sp53)) :=
  have _h1790 : Nonempty TopologyByExample.LongRay := condition213
  have _h1791 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic26 _ _ _ Shared03.fact498 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact821 : FirstCountableTopology (sp53) :=
  propLogic6 _ _ _ Shared03.fact501 Shared03.fact876 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact822 : ¬(SecondCountableTopology (sp53)) :=
  have _h1796 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic12 _ _ Shared03.fact504 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact823 : BaireSpace (sp53) :=
  have _h1799 : Nonempty TopologyByExample.LongRay := condition213
  have _h1800 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition721
  propLogic73 _ _ _ _ _ _ _ Shared03.fact489 Shared03.fact201 Shared03.fact862 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact824 : T0Space (sp53) :=
  propLogic6 _ _ _ Shared03.fact506 Shared03.fact262 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact825 : ¬(TopologyByExample.TDSpace (sp35)) :=
  propLogic23 _ _ Shared00.fact1347 («conditional_rule.closed-extension-t-d» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition826 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := by
  have h1808 : Nonempty TopologyByExample.LongRay := condition213
  let : Nonempty TopologyByExample.LongRay := h1808
  have h1807 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := inferInstance
  exact h1807
private theorem fact827 : ¬(T1Space (sp35)) :=
  have _h1809 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition826
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact828 : ¬(TopologyByExample.KCSpace (sp35)) :=
  have _h1812 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition826
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact829 : ¬(T2Space (sp35)) :=
  have _h1815 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition826
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact830 : ¬(TopologyByExample.DSpace (sp35)) :=
  propLogic23 _ _ Shared00.fact1333 («conditional_rule.closed-extension-d-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact831 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic23 _ _ Shared00.fact1350 («conditional_rule.closed-extension-well-filtered» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact832 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic23 _ _ Shared00.fact1345 («conditional_rule.closed-extension-sober» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact833 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic20 _ _ Shared00.fact1304 («conditional_rule.closed-extension-alexandrov-reflection» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact834 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic33 _ _ _ Shared00.fact1342 («conditional_rule.closed-extension-scott» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact835 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic23 _ _ Shared00.fact1312 («conditional_rule.closed-extension-b-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact836 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic23 _ _ Shared00.fact1315 («conditional_rule.closed-extension-c-space» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact837 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic29 _ _ Shared00.fact1328 («conditional_rule.closed-extension-core-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact838 : ¬(CompactSpace (sp35)) :=
  propLogic23 _ _ Shared00.fact1319 («conditional_rule.closed-extension-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact839 : LocallyCompactSpace (sp35) :=
  propLogic29 _ _ Shared00.fact1338 («conditional_rule.closed-extension-locally-compact» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact840 : ¬(PrespectralSpace (sp35)) :=
  propLogic23 _ _ Shared00.fact1320 («conditional_rule.closed-extension-compact-open-basis» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact841 : TopologyByExample.CoherentSpace (sp35) :=
  propLogic29 _ _ Shared00.fact1317 («conditional_rule.closed-extension-coherent» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact842 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic23 _ _ Shared00.fact1340 («conditional_rule.closed-extension-noetherian» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact843 : ¬(ZeroDimensionalSpace (sp35)) :=
  have _h1844 : Nonempty ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)) := condition826
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact844 : ¬(Finite (sp35)) :=
  propLogic23 _ _ Shared00.fact1335 («conditional_rule.closed-extension-finite» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact845 : ¬(Countable (sp35)) :=
  propLogic23 _ _ Shared00.fact1332 («conditional_rule.closed-extension-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact846 : FirstCountableTopology (sp35) :=
  propLogic29 _ _ Shared00.fact1337 («conditional_rule.closed-extension-first-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact847 : ¬(SecondCountableTopology (sp35)) :=
  propLogic23 _ _ Shared00.fact1344 («conditional_rule.closed-extension-second-countable» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact848 : BaireSpace (sp35) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact849 : T0Space (sp35) :=
  propLogic29 _ _ Shared00.fact1349 («conditional_rule.closed-extension-t0» (X := ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))
private theorem fact850 : ¬(TopologyByExample.TDSpace (sp18)) :=
  propLogic23 _ _ fact140 («conditional_rule.closed-extension-t-d» (X := (sp42)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition851 : Nonempty (sp42) := by
  have h1862 : Nonempty TopologyByExample.LongRay := condition213
  let : Nonempty TopologyByExample.LongRay := h1862
  have h1861 : Nonempty (sp42) := inferInstance
  exact h1861
private theorem fact852 : ¬(T1Space (sp18)) :=
  have _h1863 : Nonempty (sp42) := condition851
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp42)))
private theorem fact853 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h1866 : Nonempty (sp42) := condition851
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp42)))
private theorem fact854 : ¬(T2Space (sp18)) :=
  have _h1869 : Nonempty (sp42) := condition851
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp42)))
private theorem fact855 : TopologyByExample.DSpace (sp18) :=
  propLogic29 _ _ fact144 («conditional_rule.closed-extension-d-space» (X := (sp42)))
private theorem fact856 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic23 _ _ fact145 («conditional_rule.closed-extension-well-filtered» (X := (sp42)))
private theorem fact857 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic23 _ _ fact146 («conditional_rule.closed-extension-sober» (X := (sp42)))
private theorem fact858 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic20 _ _ fact147 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp42)))
private theorem fact859 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic33 _ _ _ fact148 («conditional_rule.closed-extension-scott» (X := (sp42)))
private theorem fact860 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic23 _ _ fact149 («conditional_rule.closed-extension-b-space» (X := (sp42)))
private theorem fact861 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic23 _ _ fact150 («conditional_rule.closed-extension-c-space» (X := (sp42)))
private theorem fact862 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic29 _ _ fact151 («conditional_rule.closed-extension-core-compact» (X := (sp42)))
private theorem fact863 : ¬(CompactSpace (sp18)) :=
  propLogic23 _ _ fact152 («conditional_rule.closed-extension-compact» (X := (sp42)))
private theorem fact864 : LocallyCompactSpace (sp18) :=
  propLogic29 _ _ fact153 («conditional_rule.closed-extension-locally-compact» (X := (sp42)))
private theorem fact865 : ¬(PrespectralSpace (sp18)) :=
  propLogic23 _ _ fact154 («conditional_rule.closed-extension-compact-open-basis» (X := (sp42)))
private theorem fact866 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic29 _ _ fact155 («conditional_rule.closed-extension-coherent» (X := (sp42)))
private theorem fact867 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic23 _ _ fact156 («conditional_rule.closed-extension-noetherian» (X := (sp42)))
private theorem fact868 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h1898 : Nonempty (sp42) := condition851
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp42)))
private theorem fact869 : ¬(Finite (sp18)) :=
  propLogic23 _ _ fact158 («conditional_rule.closed-extension-finite» (X := (sp42)))
private theorem fact870 : ¬(Countable (sp18)) :=
  propLogic23 _ _ fact159 («conditional_rule.closed-extension-countable» (X := (sp42)))
private theorem fact871 : FirstCountableTopology (sp18) :=
  propLogic29 _ _ fact160 («conditional_rule.closed-extension-first-countable» (X := (sp42)))
private theorem fact872 : ¬(SecondCountableTopology (sp18)) :=
  propLogic23 _ _ fact161 («conditional_rule.closed-extension-second-countable» (X := (sp42)))
private theorem fact873 : BaireSpace (sp18) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp42)))
private theorem fact874 : T0Space (sp18) :=
  propLogic29 _ _ fact163 («conditional_rule.closed-extension-t0» (X := (sp42)))
private theorem fact875 : TopologyByExample.TDSpace (sp46) :=
  propLogic29 _ _ fact188 («conditional_rule.closed-extension-t-d» (X := (sp67)))
private theorem fact876 : ¬(T1Space (sp46)) :=
  have _h1915 : Nonempty (sp67) := condition214
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp67)))
private theorem fact877 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1918 : Nonempty (sp67) := condition214
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp67)))
private theorem fact878 : ¬(T2Space (sp46)) :=
  have _h1921 : Nonempty (sp67) := condition214
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp67)))
private theorem fact879 : TopologyByExample.DSpace (sp46) :=
  propLogic29 _ _ fact192 («conditional_rule.closed-extension-d-space» (X := (sp67)))
private theorem fact880 : ¬(TopologyByExample.WellFilteredSpace (sp46)) :=
  propLogic23 _ _ fact193 («conditional_rule.closed-extension-well-filtered» (X := (sp67)))
private theorem fact881 : ¬(TopologyByExample.SoberSpace (sp46)) :=
  propLogic23 _ _ fact194 («conditional_rule.closed-extension-sober» (X := (sp67)))
private theorem fact882 : ¬(AlexandrovDiscrete (sp46)) :=
  propLogic20 _ _ fact195 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp67)))
private theorem fact883 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  propLogic33 _ _ _ fact196 («conditional_rule.closed-extension-scott» (X := (sp67)))
private theorem fact884 : ¬(TopologyByExample.BSpace (sp46)) :=
  propLogic23 _ _ fact197 («conditional_rule.closed-extension-b-space» (X := (sp67)))
private theorem fact885 : ¬(TopologyByExample.CSpace (sp46)) :=
  propLogic23 _ _ fact198 («conditional_rule.closed-extension-c-space» (X := (sp67)))
private theorem fact886 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic29 _ _ fact199 («conditional_rule.closed-extension-core-compact» (X := (sp67)))
private theorem fact887 : ¬(CompactSpace (sp46)) :=
  propLogic23 _ _ fact200 («conditional_rule.closed-extension-compact» (X := (sp67)))
private theorem fact888 : LocallyCompactSpace (sp46) :=
  propLogic29 _ _ fact201 («conditional_rule.closed-extension-locally-compact» (X := (sp67)))
private theorem fact889 : ¬(PrespectralSpace (sp46)) :=
  propLogic23 _ _ fact202 («conditional_rule.closed-extension-compact-open-basis» (X := (sp67)))
private theorem fact890 : TopologyByExample.CoherentSpace (sp46) :=
  propLogic29 _ _ fact203 («conditional_rule.closed-extension-coherent» (X := (sp67)))
private theorem fact891 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  propLogic23 _ _ fact204 («conditional_rule.closed-extension-noetherian» (X := (sp67)))
private theorem fact892 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1950 : Nonempty (sp67) := condition214
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp67)))
private theorem fact893 : ¬(Finite (sp46)) :=
  propLogic23 _ _ fact206 («conditional_rule.closed-extension-finite» (X := (sp67)))
private theorem fact894 : ¬(Countable (sp46)) :=
  propLogic23 _ _ fact207 («conditional_rule.closed-extension-countable» (X := (sp67)))
private theorem fact895 : FirstCountableTopology (sp46) :=
  propLogic29 _ _ fact208 («conditional_rule.closed-extension-first-countable» (X := (sp67)))
private theorem fact896 : ¬(SecondCountableTopology (sp46)) :=
  propLogic23 _ _ fact209 («conditional_rule.closed-extension-second-countable» (X := (sp67)))
private theorem fact897 : BaireSpace (sp46) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp67)))
private theorem fact898 : T0Space (sp46) :=
  propLogic29 _ _ fact211 («conditional_rule.closed-extension-t0» (X := (sp67)))
private theorem fact899 : ¬(TopologyByExample.TDSpace (sp60)) :=
  propLogic30 _ _ _ Shared03.fact155 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact900 : ¬(T1Space (sp60)) :=
  propLogic30 _ _ _ Shared03.fact1180 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact901 : ¬(TopologyByExample.KCSpace (sp60)) :=
  propLogic30 _ _ _ Shared03.fact1168 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact902 : ¬(T2Space (sp60)) :=
  propLogic30 _ _ _ Shared03.fact1182 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact903 : TopologyByExample.DSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact499 Shared03.fact907 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact904 : TopologyByExample.WellFilteredSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact507 Shared03.fact909 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact905 : TopologyByExample.SoberSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact505 Shared03.fact908 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact906 : ¬(AlexandrovDiscrete (sp60)) :=
  propLogic26 _ _ _ Shared03.fact477 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact907 : ¬(TopologyByExample.ScottTopologySpace (sp60)) :=
  propLogic26 _ _ _ Shared03.fact503 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact908 : ¬(TopologyByExample.BSpace (sp60)) :=
  propLogic26 _ _ _ Shared03.fact484 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact909 : ¬(TopologyByExample.CSpace (sp60)) :=
  propLogic26 _ _ _ Shared03.fact491 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact910 : TopologyByExample.CoreCompactSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact495 Shared03.fact113 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact911 : ¬(CompactSpace (sp60)) :=
  propLogic26 _ _ _ Shared03.fact493 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact912 : LocallyCompactSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact494 Shared03.fact112 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact913 : ¬(PrespectralSpace (sp60)) :=
  propLogic26 _ _ _ Shared03.fact483 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact914 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact492 Shared03.fact1340 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact915 : ¬(TopologicalSpace.NoetherianSpace (sp60)) :=
  propLogic26 _ _ _ Shared03.fact502 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact916 : ¬(ZeroDimensionalSpace (sp60)) :=
  propLogic26 _ _ _ Shared03.fact482 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact917 : ¬(Finite (sp60)) :=
  propLogic26 _ _ _ Shared03.fact500 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact918 : ¬(Countable (sp60)) :=
  propLogic26 _ _ _ Shared03.fact498 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact919 : FirstCountableTopology (sp60) :=
  propLogic64 _ _ _ Shared03.fact501 Shared03.fact934 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact920 : ¬(SecondCountableTopology (sp60)) :=
  propLogic26 _ _ _ Shared03.fact504 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact921 : BaireSpace (sp60) :=
  propLogic64 _ _ _ Shared03.fact489 Shared01.fact377 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact922 : T0Space (sp60) :=
  propLogic64 _ _ _ Shared03.fact506 Shared03.fact161 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact923 : TopologyByExample.TDSpace (sp64) :=
  propLogic16 _ _ Shared03.fact490 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact924 : ¬(T1Space (sp64)) :=
  have _h2015 : Nonempty TopologyByExample.LongRay := condition213
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact925 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h2018 : Nonempty TopologyByExample.LongRay := condition213
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact926 : ¬(T2Space (sp64)) :=
  have _h2021 : Nonempty TopologyByExample.LongRay := condition213
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact927 : TopologyByExample.DSpace (sp64) :=
  propLogic16 _ _ Shared03.fact499 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact928 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic16 _ _ Shared03.fact507 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact929 : TopologyByExample.SoberSpace (sp64) :=
  propLogic16 _ _ Shared03.fact505 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact930 : ¬(AlexandrovDiscrete (sp64)) :=
  propLogic12 _ _ Shared03.fact477 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact931 : ¬(TopologyByExample.ScottTopologySpace (sp64)) :=
  propLogic102 _ _ _ Shared03.fact503 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact932 : ¬(TopologyByExample.BSpace (sp64)) :=
  propLogic14 _ _ Shared03.fact484 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact933 : ¬(TopologyByExample.CSpace (sp64)) :=
  propLogic14 _ _ Shared03.fact491 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact934 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic16 _ _ Shared03.fact495 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact935 : ¬(CompactSpace (sp64)) :=
  propLogic14 _ _ Shared03.fact493 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact936 : LocallyCompactSpace (sp64) :=
  propLogic16 _ _ Shared03.fact494 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact937 : ¬(PrespectralSpace (sp64)) :=
  propLogic14 _ _ Shared03.fact483 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact938 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic16 _ _ Shared03.fact492 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact939 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic14 _ _ Shared03.fact502 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact940 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h2050 : Nonempty TopologyByExample.LongRay := condition213
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact941 : ¬(Finite (sp64)) :=
  propLogic14 _ _ Shared03.fact500 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact942 : ¬(Countable (sp64)) :=
  propLogic14 _ _ Shared03.fact498 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact943 : FirstCountableTopology (sp64) :=
  propLogic16 _ _ Shared03.fact501 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact944 : ¬(SecondCountableTopology (sp64)) :=
  propLogic14 _ _ Shared03.fact504 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact945 : BaireSpace (sp64) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact946 : T0Space (sp64) :=
  propLogic16 _ _ Shared03.fact506 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact947 : TopologyByExample.TDSpace (sp65) :=
  propLogic29 _ _ Shared03.fact490 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact948 : ¬(T1Space (sp65)) :=
  have _h2067 : Nonempty TopologyByExample.LongRay := condition213
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact949 : ¬(TopologyByExample.KCSpace (sp65)) :=
  have _h2070 : Nonempty TopologyByExample.LongRay := condition213
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact950 : ¬(T2Space (sp65)) :=
  have _h2073 : Nonempty TopologyByExample.LongRay := condition213
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact951 : TopologyByExample.DSpace (sp65) :=
  propLogic29 _ _ Shared03.fact499 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact952 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic29 _ _ Shared03.fact507 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact953 : TopologyByExample.SoberSpace (sp65) :=
  propLogic29 _ _ Shared03.fact505 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact954 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic23 _ _ Shared03.fact477 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact955 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic23 _ _ Shared03.fact503 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact956 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic23 _ _ Shared03.fact484 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact957 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic23 _ _ Shared03.fact491 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact958 : TopologyByExample.CoreCompactSpace (sp65) :=
  propLogic29 _ _ Shared03.fact495 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact959 : CompactSpace (sp65) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact960 : LocallyCompactSpace (sp65) :=
  propLogic29 _ _ Shared03.fact494 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact961 : ¬(PrespectralSpace (sp65)) :=
  propLogic23 _ _ Shared03.fact483 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact962 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic29 _ _ Shared03.fact492 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact963 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic23 _ _ Shared03.fact502 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact964 : ¬(ZeroDimensionalSpace (sp65)) :=
  have _h2102 : Nonempty TopologyByExample.LongRay := condition213
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact965 : ¬(Finite (sp65)) :=
  propLogic23 _ _ Shared03.fact500 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact966 : ¬(Countable (sp65)) :=
  propLogic23 _ _ Shared03.fact498 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact967 : FirstCountableTopology (sp65) :=
  propLogic29 _ _ Shared03.fact501 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact968 : ¬(SecondCountableTopology (sp65)) :=
  propLogic23 _ _ Shared03.fact504 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact969 : BaireSpace (sp65) :=
  propLogic29 _ _ Shared03.fact489 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact970 : T0Space (sp65) :=
  propLogic29 _ _ Shared03.fact506 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact971 : TopologyByExample.TDSpace (sp23) :=
  propLogic28 _ _ _ Shared03.fact438 Shared03.fact1144 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact972 : ¬(T1Space (sp23)) :=
  propLogic25 _ _ _ Shared03.fact1147 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact973 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact1135 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact974 : ¬(T2Space (sp23)) :=
  propLogic25 _ _ _ Shared03.fact1148 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact975 : ¬(TopologyByExample.DSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact1131 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact976 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact1149 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact977 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact1142 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact978 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic19 _ _ _ Shared03.fact411 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact979 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact439 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact980 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact417 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact981 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact982 : ¬(TopologyByExample.CoreCompactSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact428 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact983 : ¬(CompactSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact423 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact984 : ¬(LocallyCompactSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact985 : ¬(PrespectralSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact424 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact986 : ¬(TopologyByExample.CoherentSpace (sp23)) :=
  propLogic25 _ _ _ Shared03.fact1129 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact987 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact437 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact988 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic19 _ _ _ Shared03.fact442 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact989 : ¬(Finite (sp23)) :=
  propLogic19 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact990 : ¬(Countable (sp23)) :=
  propLogic19 _ _ _ Shared03.fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact991 : FirstCountableTopology (sp23) :=
  propLogic28 _ _ _ Shared03.fact436 Shared03.fact1134 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact992 : SecondCountableTopology (sp23) :=
  propLogic28 _ _ _ Shared03.fact435 Shared03.fact1138 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact993 : BaireSpace (sp23) :=
  propLogic28 _ _ _ Shared03.fact418 Shared03.fact1128 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact994 : T0Space (sp23) :=
  propLogic28 _ _ _ Shared03.fact440 Shared03.fact1145 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact995 : ¬(TopologyByExample.TDSpace (sp31)) :=
  propLogic25 _ _ _ Shared00.fact1063 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact996 : ¬(T1Space (sp31)) :=
  propLogic25 _ _ _ Shared00.fact1066 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact997 : ¬(TopologyByExample.KCSpace (sp31)) :=
  propLogic25 _ _ _ Shared00.fact1054 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact998 : ¬(T2Space (sp31)) :=
  propLogic25 _ _ _ Shared00.fact1068 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact999 : TopologyByExample.DSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact432 Shared00.fact1047 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1000 : TopologyByExample.WellFilteredSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact441 Shared00.fact1070 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1001 : TopologyByExample.SoberSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact427 Shared00.fact1062 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1002 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic19 _ _ _ Shared03.fact411 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1003 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact439 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1004 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact417 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1005 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1006 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact428 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1007 : ¬(CompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact423 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1008 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1009 : ¬(PrespectralSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact424 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1010 : ¬(TopologyByExample.CoherentSpace (sp31)) :=
  propLogic25 _ _ _ Shared00.fact1034 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1011 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact437 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1012 : ¬(ZeroDimensionalSpace (sp31)) :=
  propLogic19 _ _ _ Shared03.fact442 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1013 : ¬(Finite (sp31)) :=
  propLogic19 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1014 : ¬(Countable (sp31)) :=
  propLogic19 _ _ _ Shared03.fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1015 : FirstCountableTopology (sp31) :=
  propLogic28 _ _ _ Shared03.fact436 Shared00.fact1052 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1016 : SecondCountableTopology (sp31) :=
  propLogic28 _ _ _ Shared03.fact435 Shared00.fact1060 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1017 : BaireSpace (sp31) :=
  propLogic28 _ _ _ Shared03.fact418 Shared00.fact1027 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1018 : T0Space (sp31) :=
  propLogic28 _ _ _ Shared03.fact440 Shared00.fact1065 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1019 : TopologyByExample.TDSpace (sp4) :=
  propLogic29 _ _ fact971 («conditional_rule.open-extension-t-d» (X := (sp23)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1020 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2217 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2217
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1021 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2218 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1020
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2218
  have h2219 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2219
  have h2216 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2216
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1022 : Nonempty (sp23) := by
  have h2220 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1021
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2220
  have h2215 : Nonempty (sp23) := inferInstance
  exact h2215
private theorem fact1023 : ¬(T1Space (sp4)) :=
  have _h2221 : Nonempty (sp23) := condition1022
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp23)))
private theorem fact1024 : ¬(TopologyByExample.KCSpace (sp4)) :=
  have _h2224 : Nonempty (sp23) := condition1022
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp23)))
private theorem fact1025 : ¬(T2Space (sp4)) :=
  have _h2227 : Nonempty (sp23) := condition1022
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp23)))
private theorem fact1026 : ¬(TopologyByExample.DSpace (sp4)) :=
  propLogic23 _ _ fact975 («conditional_rule.open-extension-d-space» (X := (sp23)))
private theorem fact1027 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic23 _ _ fact976 («conditional_rule.open-extension-well-filtered» (X := (sp23)))
private theorem fact1028 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic23 _ _ fact977 («conditional_rule.open-extension-sober» (X := (sp23)))
private theorem fact1029 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic23 _ _ fact978 («conditional_rule.open-extension-alexandrov» (X := (sp23)))
private theorem fact1030 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic23 _ _ fact979 («conditional_rule.open-extension-scott» (X := (sp23)))
private theorem fact1031 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic23 _ _ fact980 («conditional_rule.open-extension-b-space» (X := (sp23)))
private theorem fact1032 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic23 _ _ fact981 («conditional_rule.open-extension-c-space» (X := (sp23)))
private theorem fact1033 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic23 _ _ fact982 («conditional_rule.open-extension-core-compact» (X := (sp23)))
private theorem fact1034 : CompactSpace (sp4) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp23)))
private theorem fact1035 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic23 _ _ fact984 («conditional_rule.open-extension-locally-compact» (X := (sp23)))
private theorem fact1036 : ¬(PrespectralSpace (sp4)) :=
  propLogic23 _ _ fact985 («conditional_rule.open-extension-compact-open-basis» (X := (sp23)))
private theorem fact1037 : ¬(TopologyByExample.CoherentSpace (sp4)) :=
  propLogic23 _ _ fact986 («conditional_rule.open-extension-coherent» (X := (sp23)))
private theorem fact1038 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic23 _ _ fact987 («conditional_rule.open-extension-noetherian» (X := (sp23)))
private theorem fact1039 : ¬(ZeroDimensionalSpace (sp4)) :=
  have _h2256 : Nonempty (sp23) := condition1022
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp23)))
private theorem fact1040 : ¬(Finite (sp4)) :=
  propLogic23 _ _ fact989 («conditional_rule.open-extension-finite» (X := (sp23)))
private theorem fact1041 : ¬(Countable (sp4)) :=
  propLogic23 _ _ fact990 («conditional_rule.open-extension-countable» (X := (sp23)))
private theorem fact1042 : FirstCountableTopology (sp4) :=
  propLogic29 _ _ fact991 («conditional_rule.open-extension-first-countable» (X := (sp23)))
private theorem fact1043 : SecondCountableTopology (sp4) :=
  propLogic29 _ _ fact992 («conditional_rule.open-extension-second-countable» (X := (sp23)))
private theorem fact1044 : BaireSpace (sp4) :=
  propLogic29 _ _ fact993 («conditional_rule.open-extension-baire» (X := (sp23)))
private theorem fact1045 : T0Space (sp4) :=
  propLogic29 _ _ fact994 («conditional_rule.open-extension-t0» (X := (sp23)))
private theorem fact1046 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic23 _ _ fact995 («conditional_rule.open-extension-t-d» (X := (sp31)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1047 : Nonempty TopologyByExample.Telophase := by
  have h2275 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2275
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1048 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2276 : Nonempty TopologyByExample.Telophase := condition1047
  let : Nonempty TopologyByExample.Telophase := h2276
  have h2277 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  let : Nonempty TopologyByExample.NatTopScottSpace := h2277
  have h2274 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2274
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1049 : Nonempty (sp31) := by
  have h2278 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1048
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2278
  have h2273 : Nonempty (sp31) := inferInstance
  exact h2273
private theorem fact1050 : ¬(T1Space (sp10)) :=
  have _h2279 : Nonempty (sp31) := condition1049
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp31)))
private theorem fact1051 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2282 : Nonempty (sp31) := condition1049
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp31)))
private theorem fact1052 : ¬(T2Space (sp10)) :=
  have _h2285 : Nonempty (sp31) := condition1049
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp31)))
private theorem fact1053 : TopologyByExample.DSpace (sp10) :=
  propLogic29 _ _ fact999 («conditional_rule.open-extension-d-space» (X := (sp31)))
private theorem fact1054 : TopologyByExample.WellFilteredSpace (sp10) :=
  propLogic29 _ _ fact1000 («conditional_rule.open-extension-well-filtered» (X := (sp31)))
private theorem fact1055 : TopologyByExample.SoberSpace (sp10) :=
  propLogic29 _ _ fact1001 («conditional_rule.open-extension-sober» (X := (sp31)))
private theorem fact1056 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic23 _ _ fact1002 («conditional_rule.open-extension-alexandrov» (X := (sp31)))
private theorem fact1057 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic23 _ _ fact1003 («conditional_rule.open-extension-scott» (X := (sp31)))
private theorem fact1058 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic23 _ _ fact1004 («conditional_rule.open-extension-b-space» (X := (sp31)))
private theorem fact1059 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic23 _ _ fact1005 («conditional_rule.open-extension-c-space» (X := (sp31)))
private theorem fact1060 : ¬(TopologyByExample.CoreCompactSpace (sp10)) :=
  propLogic23 _ _ fact1006 («conditional_rule.open-extension-core-compact» (X := (sp31)))
private theorem fact1061 : CompactSpace (sp10) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp31)))
private theorem fact1062 : ¬(LocallyCompactSpace (sp10)) :=
  propLogic23 _ _ fact1008 («conditional_rule.open-extension-locally-compact» (X := (sp31)))
private theorem fact1063 : ¬(PrespectralSpace (sp10)) :=
  propLogic23 _ _ fact1009 («conditional_rule.open-extension-compact-open-basis» (X := (sp31)))
private theorem fact1064 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic23 _ _ fact1010 («conditional_rule.open-extension-coherent» (X := (sp31)))
private theorem fact1065 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic23 _ _ fact1011 («conditional_rule.open-extension-noetherian» (X := (sp31)))
private theorem fact1066 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2314 : Nonempty (sp31) := condition1049
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp31)))
private theorem fact1067 : ¬(Finite (sp10)) :=
  propLogic23 _ _ fact1013 («conditional_rule.open-extension-finite» (X := (sp31)))
private theorem fact1068 : ¬(Countable (sp10)) :=
  propLogic23 _ _ fact1014 («conditional_rule.open-extension-countable» (X := (sp31)))
private theorem fact1069 : FirstCountableTopology (sp10) :=
  propLogic29 _ _ fact1015 («conditional_rule.open-extension-first-countable» (X := (sp31)))
private theorem fact1070 : SecondCountableTopology (sp10) :=
  propLogic29 _ _ fact1016 («conditional_rule.open-extension-second-countable» (X := (sp31)))
private theorem fact1071 : BaireSpace (sp10) :=
  propLogic29 _ _ fact1017 («conditional_rule.open-extension-baire» (X := (sp31)))
private theorem fact1072 : T0Space (sp10) :=
  propLogic29 _ _ fact1018 («conditional_rule.open-extension-t0» (X := (sp31)))
private theorem fact1073 : TopologyByExample.TDSpace (sp25) :=
  propLogic29 _ _ Shared03.fact1327 («conditional_rule.closed-extension-t-d» (X := (sp51)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1074 : Nonempty (sp51) := by
  have h2332 : Nonempty (sp69) := condition24
  let : Nonempty (sp69) := h2332
  have h2333 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h2333
  have h2331 : Nonempty (sp51) := inferInstance
  exact h2331
private theorem fact1075 : ¬(T1Space (sp25)) :=
  have _h2334 : Nonempty (sp51) := condition1074
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp51)))
private theorem fact1076 : ¬(TopologyByExample.KCSpace (sp25)) :=
  have _h2337 : Nonempty (sp51) := condition1074
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp51)))
private theorem fact1077 : ¬(T2Space (sp25)) :=
  have _h2340 : Nonempty (sp51) := condition1074
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp51)))
private theorem fact1078 : ¬(TopologyByExample.DSpace (sp25)) :=
  propLogic23 _ _ Shared03.fact1313 («conditional_rule.closed-extension-d-space» (X := (sp51)))
private theorem fact1079 : ¬(TopologyByExample.WellFilteredSpace (sp25)) :=
  propLogic23 _ _ Shared03.fact1334 («conditional_rule.closed-extension-well-filtered» (X := (sp51)))
private theorem fact1080 : ¬(TopologyByExample.SoberSpace (sp25)) :=
  propLogic23 _ _ Shared03.fact1325 («conditional_rule.closed-extension-sober» (X := (sp51)))
private theorem fact1081 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic20 _ _ fact238 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp51)))
private theorem fact1082 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic33 _ _ _ fact239 («conditional_rule.closed-extension-scott» (X := (sp51)))
private theorem fact1083 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic23 _ _ fact240 («conditional_rule.closed-extension-b-space» (X := (sp51)))
private theorem fact1084 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic23 _ _ fact241 («conditional_rule.closed-extension-c-space» (X := (sp51)))
private theorem fact1085 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic29 _ _ Shared03.fact1309 («conditional_rule.closed-extension-core-compact» (X := (sp51)))
private theorem fact1086 : ¬(CompactSpace (sp25)) :=
  propLogic23 _ _ Shared03.fact1305 («conditional_rule.closed-extension-compact» (X := (sp51)))
private theorem fact1087 : LocallyCompactSpace (sp25) :=
  propLogic29 _ _ fact32 («conditional_rule.closed-extension-locally-compact» (X := (sp51)))
private theorem fact1088 : ¬(PrespectralSpace (sp25)) :=
  propLogic23 _ _ fact242 («conditional_rule.closed-extension-compact-open-basis» (X := (sp51)))
private theorem fact1089 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic23 _ _ Shared03.fact1303 («conditional_rule.closed-extension-coherent» (X := (sp51)))
private theorem fact1090 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic23 _ _ fact243 («conditional_rule.closed-extension-noetherian» (X := (sp51)))
private theorem fact1091 : ¬(ZeroDimensionalSpace (sp25)) :=
  have _h2369 : Nonempty (sp51) := condition1074
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp51)))
private theorem fact1092 : ¬(Finite (sp25)) :=
  propLogic23 _ _ fact245 («conditional_rule.closed-extension-finite» (X := (sp51)))
private theorem fact1093 : ¬(Countable (sp25)) :=
  propLogic23 _ _ fact246 («conditional_rule.closed-extension-countable» (X := (sp51)))
private theorem fact1094 : FirstCountableTopology (sp25) :=
  propLogic29 _ _ fact248 («conditional_rule.closed-extension-first-countable» (X := (sp51)))
private theorem fact1095 : SecondCountableTopology (sp25) :=
  propLogic29 _ _ fact250 («conditional_rule.closed-extension-second-countable» (X := (sp51)))
private theorem fact1096 : BaireSpace (sp25) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp51)))
private theorem fact1097 : T0Space (sp25) :=
  propLogic29 _ _ Shared03.fact1330 («conditional_rule.closed-extension-t0» (X := (sp51)))
private theorem fact1098 : ¬(TopologyByExample.TDSpace (sp7)) :=
  propLogic23 _ _ fact251 («conditional_rule.closed-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1099 : Nonempty (sp29) := by
  have h2387 : Nonempty (sp69) := condition24
  let : Nonempty (sp69) := h2387
  have h2386 : Nonempty (sp29) := inferInstance
  exact h2386
private theorem fact1100 : ¬(T1Space (sp7)) :=
  have _h2388 : Nonempty (sp29) := condition1099
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp29)))
private theorem fact1101 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2391 : Nonempty (sp29) := condition1099
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp29)))
private theorem fact1102 : ¬(T2Space (sp7)) :=
  have _h2394 : Nonempty (sp29) := condition1099
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp29)))
private theorem fact1103 : TopologyByExample.DSpace (sp7) :=
  propLogic29 _ _ fact255 («conditional_rule.closed-extension-d-space» (X := (sp29)))
private theorem fact1104 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic23 _ _ fact256 («conditional_rule.closed-extension-well-filtered» (X := (sp29)))
private theorem fact1105 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic23 _ _ fact257 («conditional_rule.closed-extension-sober» (X := (sp29)))
private theorem fact1106 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic20 _ _ fact258 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp29)))
private theorem fact1107 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic33 _ _ _ fact259 («conditional_rule.closed-extension-scott» (X := (sp29)))
private theorem fact1108 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic23 _ _ fact260 («conditional_rule.closed-extension-b-space» (X := (sp29)))
private theorem fact1109 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic23 _ _ fact261 («conditional_rule.closed-extension-c-space» (X := (sp29)))
private theorem fact1110 : TopologyByExample.CoreCompactSpace (sp7) :=
  propLogic29 _ _ fact262 («conditional_rule.closed-extension-core-compact» (X := (sp29)))
private theorem fact1111 : ¬(CompactSpace (sp7)) :=
  propLogic23 _ _ fact263 («conditional_rule.closed-extension-compact» (X := (sp29)))
private theorem fact1112 : LocallyCompactSpace (sp7) :=
  propLogic29 _ _ fact264 («conditional_rule.closed-extension-locally-compact» (X := (sp29)))
private theorem fact1113 : ¬(PrespectralSpace (sp7)) :=
  propLogic23 _ _ fact265 («conditional_rule.closed-extension-compact-open-basis» (X := (sp29)))
private theorem fact1114 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic23 _ _ fact266 («conditional_rule.closed-extension-coherent» (X := (sp29)))
private theorem fact1115 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic23 _ _ fact267 («conditional_rule.closed-extension-noetherian» (X := (sp29)))
private theorem fact1116 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2423 : Nonempty (sp29) := condition1099
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact1117 : ¬(Finite (sp7)) :=
  propLogic23 _ _ fact269 («conditional_rule.closed-extension-finite» (X := (sp29)))
private theorem fact1118 : ¬(Countable (sp7)) :=
  propLogic23 _ _ fact270 («conditional_rule.closed-extension-countable» (X := (sp29)))
private theorem fact1119 : FirstCountableTopology (sp7) :=
  propLogic29 _ _ fact271 («conditional_rule.closed-extension-first-countable» (X := (sp29)))
private theorem fact1120 : SecondCountableTopology (sp7) :=
  propLogic29 _ _ fact272 («conditional_rule.closed-extension-second-countable» (X := (sp29)))
private theorem fact1121 : BaireSpace (sp7) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp29)))
private theorem fact1122 : T0Space (sp7) :=
  propLogic29 _ _ fact274 («conditional_rule.closed-extension-t0» (X := (sp29)))
private theorem fact1123 : ¬(TopologyByExample.TDSpace (sp49)) :=
  have _h2438 : Nonempty (sp69) := condition24
  have _h2439 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic30 _ _ _ Shared03.fact155 («conditional_rule.product-t-d» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1124 : ¬(T1Space (sp49)) :=
  have _h2442 : Nonempty (sp69) := condition24
  have _h2443 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic30 _ _ _ Shared03.fact1180 («conditional_rule.product-t1» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1125 : ¬(TopologyByExample.KCSpace (sp49)) :=
  have _h2446 : Nonempty (sp69) := condition24
  have _h2447 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic71 _ _ _ Shared03.fact464 («conditional_rule.product-kc-space-factors» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1126 : ¬(T2Space (sp49)) :=
  have _h2450 : Nonempty (sp69) := condition24
  have _h2451 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic26 _ _ _ Shared03.fact468 («conditional_rule.product-t2» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1127 : TopologyByExample.DSpace (sp49) :=
  propLogic6 _ _ _ Shared03.fact461 Shared03.fact907 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1128 : TopologyByExample.WellFilteredSpace (sp49) :=
  propLogic6 _ _ _ Shared03.fact469 Shared03.fact909 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1129 : TopologyByExample.SoberSpace (sp49) :=
  propLogic6 _ _ _ Shared03.fact466 Shared03.fact908 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1130 : ¬(AlexandrovDiscrete (sp49)) :=
  have _h2460 : Nonempty (sp69) := condition24
  have _h2461 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic26 _ _ _ Shared03.fact445 («conditional_rule.product-alexandrov» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1131 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  have _h2464 : Nonempty (sp69) := condition24
  have _h2465 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic39 _ _ _ _ _ Shared03.fact465 («conditional_rule.product-scott-transfers» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1132 : ¬(TopologyByExample.BSpace (sp49)) :=
  have _h2468 : Nonempty (sp69) := condition24
  have _h2469 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic26 _ _ _ Shared03.fact444 («conditional_rule.product-b-space» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1133 : ¬(TopologyByExample.CSpace (sp49)) :=
  have _h2472 : Nonempty (sp69) := condition24
  have _h2473 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic26 _ _ _ Shared03.fact450 («conditional_rule.product-c-space» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1134 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic6 _ _ _ Shared03.fact458 Shared03.fact113 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1135 : ¬(CompactSpace (sp49)) :=
  have _h2478 : Nonempty (sp69) := condition24
  have _h2479 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic26 _ _ _ Shared03.fact454 («conditional_rule.product-compact» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1136 : LocallyCompactSpace (sp49) :=
  propLogic6 _ _ _ Shared03.fact457 Shared03.fact112 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1137 : ¬(PrespectralSpace (sp49)) :=
  have _h2484 : Nonempty (sp69) := condition24
  have _h2485 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic26 _ _ _ Shared03.fact443 («conditional_rule.product-compact-open-basis» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1138 : ¬(TopologyByExample.CoherentSpace (sp49)) :=
  have _h2488 : Nonempty (sp69) := condition24
  have _h2489 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic24 _ _ _ _ _ Shared03.fact451 («conditional_rule.product-coherent-transfers» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1139 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  have _h2492 : Nonempty (sp69) := condition24
  have _h2493 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic26 _ _ _ Shared03.fact462 («conditional_rule.product-noetherian» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1140 : ¬(ZeroDimensionalSpace (sp49)) :=
  have _h2496 : Nonempty (sp69) := condition24
  have _h2497 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic26 _ _ _ Shared03.fact470 («conditional_rule.product-zero-dimensional» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1141 : ¬(Finite (sp49)) :=
  have _h2500 : Nonempty (sp69) := condition24
  have _h2501 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic26 _ _ _ Shared03.fact463 («conditional_rule.product-finite» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1142 : ¬(Countable (sp49)) :=
  have _h2504 : Nonempty (sp69) := condition24
  have _h2505 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic26 _ _ _ Shared03.fact460 («conditional_rule.product-countable» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1143 : FirstCountableTopology (sp49) :=
  propLogic6 _ _ _ fact247 Shared03.fact934 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1144 : SecondCountableTopology (sp49) :=
  propLogic6 _ _ _ fact249 Shared03.fact933 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1145 : BaireSpace (sp49) :=
  have _h2512 : Nonempty (sp69) := condition24
  have _h2513 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  propLogic73 _ _ _ _ _ _ _ Shared03.fact447 Shared03.fact112 Shared03.fact909 («conditional_rule.product-baire-transfers» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1146 : T0Space (sp49) :=
  propLogic6 _ _ _ Shared03.fact467 Shared03.fact161 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp69)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1147 : TopologyByExample.TDSpace (sp54) :=
  propLogic16 _ _ Shared03.fact449 («conditional_rule.closed-extension-t-d» (X := (sp69)))
private theorem fact1148 : ¬(T1Space (sp54)) :=
  have _h2520 : Nonempty (sp69) := condition24
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp69)))
private theorem fact1149 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h2523 : Nonempty (sp69) := condition24
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp69)))
private theorem fact1150 : ¬(T2Space (sp54)) :=
  have _h2526 : Nonempty (sp69) := condition24
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp69)))
private theorem fact1151 : TopologyByExample.DSpace (sp54) :=
  propLogic16 _ _ Shared03.fact461 («conditional_rule.closed-extension-d-space» (X := (sp69)))
private theorem fact1152 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic16 _ _ Shared03.fact469 («conditional_rule.closed-extension-well-filtered» (X := (sp69)))
private theorem fact1153 : TopologyByExample.SoberSpace (sp54) :=
  propLogic16 _ _ Shared03.fact466 («conditional_rule.closed-extension-sober» (X := (sp69)))
private theorem fact1154 : ¬(AlexandrovDiscrete (sp54)) :=
  propLogic12 _ _ Shared03.fact445 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp69)))
private theorem fact1155 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  propLogic102 _ _ _ Shared03.fact465 («conditional_rule.closed-extension-scott» (X := (sp69)))
private theorem fact1156 : ¬(TopologyByExample.BSpace (sp54)) :=
  propLogic14 _ _ Shared03.fact444 («conditional_rule.closed-extension-b-space» (X := (sp69)))
private theorem fact1157 : ¬(TopologyByExample.CSpace (sp54)) :=
  propLogic14 _ _ Shared03.fact450 («conditional_rule.closed-extension-c-space» (X := (sp69)))
private theorem fact1158 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic16 _ _ Shared03.fact458 («conditional_rule.closed-extension-core-compact» (X := (sp69)))
private theorem fact1159 : ¬(CompactSpace (sp54)) :=
  propLogic14 _ _ Shared03.fact454 («conditional_rule.closed-extension-compact» (X := (sp69)))
private theorem fact1160 : LocallyCompactSpace (sp54) :=
  propLogic16 _ _ Shared03.fact457 («conditional_rule.closed-extension-locally-compact» (X := (sp69)))
private theorem fact1161 : ¬(PrespectralSpace (sp54)) :=
  propLogic14 _ _ Shared03.fact443 («conditional_rule.closed-extension-compact-open-basis» (X := (sp69)))
private theorem fact1162 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  propLogic14 _ _ Shared03.fact451 («conditional_rule.closed-extension-coherent» (X := (sp69)))
private theorem fact1163 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  propLogic14 _ _ Shared03.fact462 («conditional_rule.closed-extension-noetherian» (X := (sp69)))
private theorem fact1164 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h2555 : Nonempty (sp69) := condition24
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp69)))
private theorem fact1165 : ¬(Finite (sp54)) :=
  propLogic14 _ _ Shared03.fact463 («conditional_rule.closed-extension-finite» (X := (sp69)))
private theorem fact1166 : ¬(Countable (sp54)) :=
  propLogic14 _ _ Shared03.fact460 («conditional_rule.closed-extension-countable» (X := (sp69)))
private theorem fact1167 : FirstCountableTopology (sp54) :=
  propLogic16 _ _ fact247 («conditional_rule.closed-extension-first-countable» (X := (sp69)))
private theorem fact1168 : SecondCountableTopology (sp54) :=
  propLogic16 _ _ fact249 («conditional_rule.closed-extension-second-countable» (X := (sp69)))
private theorem fact1169 : BaireSpace (sp54) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp69)))
private theorem fact1170 : T0Space (sp54) :=
  propLogic16 _ _ Shared03.fact467 («conditional_rule.closed-extension-t0» (X := (sp69)))
private theorem fact1171 : ¬(TopologyByExample.TDSpace (sp0)) :=
  propLogic23 _ _ fact323 («conditional_rule.closed-extension-t-d» (X := (sp6)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1172 : Nonempty (sp6) := by
  have h2573 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition441
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2573
  have h2572 : Nonempty (sp6) := inferInstance
  exact h2572
private theorem fact1173 : ¬(T1Space (sp0)) :=
  have _h2574 : Nonempty (sp6) := condition1172
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp6)))
private theorem fact1174 : ¬(TopologyByExample.KCSpace (sp0)) :=
  have _h2577 : Nonempty (sp6) := condition1172
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp6)))
private theorem fact1175 : ¬(T2Space (sp0)) :=
  have _h2580 : Nonempty (sp6) := condition1172
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp6)))
private theorem fact1176 : TopologyByExample.DSpace (sp0) :=
  propLogic29 _ _ fact328 («conditional_rule.closed-extension-d-space» (X := (sp6)))
private theorem fact1177 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic23 _ _ fact329 («conditional_rule.closed-extension-well-filtered» (X := (sp6)))
private theorem fact1178 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic23 _ _ fact330 («conditional_rule.closed-extension-sober» (X := (sp6)))
private theorem fact1179 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic20 _ _ fact331 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp6)))
private theorem fact1180 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic33 _ _ _ fact332 («conditional_rule.closed-extension-scott» (X := (sp6)))
private theorem fact1181 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic23 _ _ fact333 («conditional_rule.closed-extension-b-space» (X := (sp6)))
private theorem fact1182 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic23 _ _ fact334 («conditional_rule.closed-extension-c-space» (X := (sp6)))
private theorem fact1183 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic29 _ _ fact336 («conditional_rule.closed-extension-core-compact» (X := (sp6)))
private theorem fact1184 : ¬(CompactSpace (sp0)) :=
  propLogic23 _ _ fact340 («conditional_rule.closed-extension-compact» (X := (sp6)))
private theorem fact1185 : LocallyCompactSpace (sp0) :=
  propLogic29 _ _ fact342 («conditional_rule.closed-extension-locally-compact» (X := (sp6)))
private theorem fact1186 : PrespectralSpace (sp0) :=
  propLogic29 _ _ fact344 («conditional_rule.closed-extension-compact-open-basis» (X := (sp6)))
private theorem fact1187 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic23 _ _ fact346 («conditional_rule.closed-extension-coherent» (X := (sp6)))
private theorem fact1188 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic23 _ _ fact348 («conditional_rule.closed-extension-noetherian» (X := (sp6)))
private theorem fact1189 : ¬(ZeroDimensionalSpace (sp0)) :=
  have _h2609 : Nonempty (sp6) := condition1172
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp6)))
private theorem fact1190 : ¬(Finite (sp0)) :=
  propLogic23 _ _ fact350 («conditional_rule.closed-extension-finite» (X := (sp6)))
private theorem fact1191 : ¬(Countable (sp0)) :=
  propLogic23 _ _ fact352 («conditional_rule.closed-extension-countable» (X := (sp6)))
private theorem fact1192 : FirstCountableTopology (sp0) :=
  propLogic29 _ _ fact354 («conditional_rule.closed-extension-first-countable» (X := (sp6)))
private theorem fact1193 : SecondCountableTopology (sp0) :=
  propLogic29 _ _ fact356 («conditional_rule.closed-extension-second-countable» (X := (sp6)))
private theorem fact1194 : BaireSpace (sp0) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp6)))
private theorem fact1195 : T0Space (sp0) :=
  propLogic29 _ _ fact359 («conditional_rule.closed-extension-t0» (X := (sp6)))
private theorem fact1196 : TopologyByExample.TDSpace (sp9) :=
  propLogic29 _ _ fact360 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1197 : Nonempty (sp32) := by
  have h2627 : Nonempty TopologyByExample.KhalimskyLine := condition337
  let : Nonempty TopologyByExample.KhalimskyLine := h2627
  have h2626 : Nonempty (sp32) := inferInstance
  exact h2626
private theorem fact1198 : ¬(T1Space (sp9)) :=
  have _h2628 : Nonempty (sp32) := condition1197
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1199 : ¬(TopologyByExample.KCSpace (sp9)) :=
  have _h2631 : Nonempty (sp32) := condition1197
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1200 : ¬(T2Space (sp9)) :=
  have _h2634 : Nonempty (sp32) := condition1197
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1201 : TopologyByExample.DSpace (sp9) :=
  propLogic29 _ _ fact364 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1202 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic23 _ _ fact365 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1203 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic23 _ _ fact366 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1204 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic20 _ _ fact367 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1205 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic33 _ _ _ fact368 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1206 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic23 _ _ fact369 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1207 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic23 _ _ fact370 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1208 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic29 _ _ fact371 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1209 : ¬(CompactSpace (sp9)) :=
  propLogic23 _ _ fact372 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1210 : LocallyCompactSpace (sp9) :=
  propLogic29 _ _ fact373 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1211 : PrespectralSpace (sp9) :=
  propLogic29 _ _ fact374 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1212 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic23 _ _ fact375 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1213 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic23 _ _ fact376 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1214 : ¬(ZeroDimensionalSpace (sp9)) :=
  have _h2663 : Nonempty (sp32) := condition1197
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1215 : ¬(Finite (sp9)) :=
  propLogic23 _ _ fact378 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1216 : ¬(Countable (sp9)) :=
  propLogic23 _ _ fact379 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1217 : FirstCountableTopology (sp9) :=
  propLogic29 _ _ fact380 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1218 : SecondCountableTopology (sp9) :=
  propLogic29 _ _ fact381 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1219 : BaireSpace (sp9) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1220 : T0Space (sp9) :=
  propLogic29 _ _ fact383 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1221 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic61 _ _ _ Shared03.fact155 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1222 : ¬(T1Space (sp22)) :=
  propLogic61 _ _ _ Shared03.fact1180 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1223 : ¬(TopologyByExample.KCSpace (sp22)) :=
  propLogic61 _ _ _ Shared03.fact1168 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1224 : ¬(T2Space (sp22)) :=
  propLogic61 _ _ _ Shared03.fact1182 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1225 : TopologyByExample.DSpace (sp22) :=
  propLogic62 _ _ _ Shared03.fact907 fact327 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1226 : TopologyByExample.WellFilteredSpace (sp50) :=
  propLogic38 _ _ _ Shared01.fact373 Shared03.fact1126 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1227 : TopologyByExample.WellFilteredSpace (sp22) :=
  propLogic62 _ _ _ Shared03.fact909 fact1226 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1228 : TopologyByExample.SoberSpace (sp50) :=
  propLogic38 _ _ _ Shared01.fact367 Shared03.fact1125 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1229 : TopologyByExample.SoberSpace (sp22) :=
  propLogic62 _ _ _ Shared03.fact908 fact1228 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1230 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic61 _ _ _ Shared03.fact170 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1231 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  have _h2699 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h2700 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic86 _ _ _ _ _ Shared03.fact1001 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1232 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic63 _ _ _ fact1231 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1233 : ¬(TopologyByExample.BSpace (sp50)) :=
  have _h2705 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h2706 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic25 _ _ _ Shared03.fact966 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1234 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic63 _ _ _ fact1233 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1235 : ¬(TopologyByExample.CSpace (sp50)) :=
  have _h2711 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h2712 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic25 _ _ _ Shared03.fact965 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1236 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic63 _ _ _ fact1235 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1237 : TopologyByExample.CoreCompactSpace (sp22) :=
  propLogic62 _ _ _ Shared03.fact113 fact335 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1238 : ¬(CompactSpace (sp22)) :=
  propLogic63 _ _ _ fact339 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1239 : LocallyCompactSpace (sp22) :=
  propLogic62 _ _ _ Shared03.fact112 fact341 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1240 : PrespectralSpace (sp22) :=
  propLogic62 _ _ _ Shared03.fact919 fact343 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1241 : ¬(TopologyByExample.CoherentSpace (sp22)) :=
  propLogic63 _ _ _ fact345 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1242 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic63 _ _ _ fact347 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1243 : ¬(ZeroDimensionalSpace (sp22)) :=
  propLogic61 _ _ _ Shared03.fact1187 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1244 : ¬(Finite (sp22)) :=
  propLogic61 _ _ _ Shared03.fact224 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1245 : ¬(Countable (sp22)) :=
  propLogic63 _ _ _ fact351 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1246 : FirstCountableTopology (sp22) :=
  propLogic62 _ _ _ Shared03.fact934 fact353 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1247 : SecondCountableTopology (sp22) :=
  propLogic62 _ _ _ Shared03.fact933 fact355 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1248 : BaireSpace (sp50) :=
  have _h2739 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h2740 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic77 _ _ _ _ _ _ _ Shared02.fact996 Shared03.fact832 Shared03.fact1126 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1249 : BaireSpace (sp22) :=
  propLogic62 _ _ _ Shared01.fact377 fact1248 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1250 : T0Space (sp22) :=
  propLogic62 _ _ _ Shared03.fact161 fact358 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp50)))
private theorem fact1251 : TopologyByExample.TDSpace (sp50) :=
  propLogic38 _ _ _ Shared01.fact369 Shared03.fact843 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1252 : ¬(T1Space (sp50)) :=
  have _h2748 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h2749 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic19 _ _ _ Shared03.fact1282 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1253 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h2752 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h2753 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic78 _ _ _ Shared03.fact996 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1254 : ¬(T2Space (sp50)) :=
  have _h2756 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h2757 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic25 _ _ _ Shared03.fact1012 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1255 : ¬(AlexandrovDiscrete (sp50)) :=
  have _h2760 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h2761 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic25 _ _ _ Shared03.fact962 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1256 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h2764 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h2765 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic25 _ _ _ Shared03.fact960 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1257 : ¬(Finite (sp50)) :=
  have _h2768 : Nonempty TopologyByExample.KhalimskyLine := condition337
  have _h2769 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition338
  propLogic25 _ _ _ Shared03.fact989 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1258 : TopologyByExample.TDSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact438 Shared03.fact1143 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1259 : ¬(T1Space (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1146 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1260 : ¬(TopologyByExample.KCSpace (sp57)) :=
  propLogic30 _ _ _ Shared02.fact385 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1261 : ¬(T2Space (sp57)) :=
  propLogic30 _ _ _ Shared02.fact393 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1262 : ¬(TopologyByExample.DSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1130 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1263 : ¬(TopologyByExample.WellFilteredSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1140 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1264 : ¬(TopologyByExample.SoberSpace (sp57)) :=
  propLogic30 _ _ _ Shared03.fact1141 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1265 : ¬(AlexandrovDiscrete (sp57)) :=
  propLogic26 _ _ _ Shared03.fact411 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1266 : ¬(TopologyByExample.ScottTopologySpace (sp57)) :=
  propLogic26 _ _ _ Shared03.fact439 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1267 : ¬(TopologyByExample.BSpace (sp57)) :=
  propLogic26 _ _ _ Shared03.fact417 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1268 : ¬(TopologyByExample.CSpace (sp57)) :=
  propLogic26 _ _ _ Shared03.fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1269 : ¬(TopologyByExample.CoreCompactSpace (sp57)) :=
  propLogic26 _ _ _ Shared03.fact428 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1270 : ¬(CompactSpace (sp57)) :=
  propLogic26 _ _ _ Shared03.fact423 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1271 : ¬(LocallyCompactSpace (sp57)) :=
  propLogic26 _ _ _ Shared03.fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1272 : ¬(PrespectralSpace (sp57)) :=
  propLogic26 _ _ _ Shared03.fact424 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1273 : TopologyByExample.CoherentSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact420 Shared02.fact376 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1274 : ¬(TopologicalSpace.NoetherianSpace (sp57)) :=
  propLogic26 _ _ _ Shared03.fact437 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1275 : ¬(ZeroDimensionalSpace (sp57)) :=
  propLogic26 _ _ _ Shared03.fact442 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1276 : ¬(Finite (sp57)) :=
  propLogic26 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1277 : ¬(Countable (sp57)) :=
  propLogic26 _ _ _ Shared03.fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1278 : FirstCountableTopology (sp57) :=
  propLogic64 _ _ _ Shared03.fact436 Shared03.fact1133 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1279 : SecondCountableTopology (sp57) :=
  propLogic64 _ _ _ Shared03.fact435 Shared03.fact1137 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1280 : BaireSpace (sp57) :=
  propLogic64 _ _ _ Shared03.fact418 Shared03.fact1124 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1281 : T0Space (sp57) :=
  propLogic64 _ _ _ Shared03.fact440 Shared03.fact1139 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1282 : ¬(TopologyByExample.TDSpace (sp16)) :=
  propLogic23 _ _ Shared02.fact943 («conditional_rule.closed-extension-t-d» (X := (sp40)))
private theorem fact1283 : ¬(T1Space (sp16)) :=
  have _h2822 : Nonempty (sp40) := condition442
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1284 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h2825 : Nonempty (sp40) := condition442
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1285 : ¬(T2Space (sp16)) :=
  have _h2828 : Nonempty (sp40) := condition442
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1286 : TopologyByExample.DSpace (sp16) :=
  propLogic29 _ _ Shared02.fact913 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1287 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic23 _ _ Shared02.fact949 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1288 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic23 _ _ Shared02.fact940 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1289 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic20 _ _ Shared02.fact886 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1290 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic33 _ _ _ Shared02.fact935 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1291 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic23 _ _ Shared02.fact893 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1292 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic23 _ _ Shared02.fact894 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1293 : ¬(TopologyByExample.CoreCompactSpace (sp16)) :=
  propLogic23 _ _ Shared02.fact905 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1294 : ¬(CompactSpace (sp16)) :=
  propLogic23 _ _ fact411 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1295 : ¬(LocallyCompactSpace (sp16)) :=
  propLogic23 _ _ Shared02.fact927 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1296 : ¬(PrespectralSpace (sp16)) :=
  propLogic23 _ _ Shared02.fact902 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1297 : TopologyByExample.CoherentSpace (sp16) :=
  propLogic29 _ _ Shared02.fact900 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1298 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic23 _ _ Shared02.fact932 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1299 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h2857 : Nonempty (sp40) := condition442
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1300 : ¬(Finite (sp16)) :=
  propLogic23 _ _ Shared02.fact917 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1301 : ¬(Countable (sp16)) :=
  propLogic23 _ _ Shared02.fact909 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1302 : FirstCountableTopology (sp16) :=
  propLogic29 _ _ Shared02.fact926 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1303 : SecondCountableTopology (sp16) :=
  propLogic29 _ _ Shared02.fact937 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1304 : BaireSpace (sp16) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1305 : T0Space (sp16) :=
  propLogic29 _ _ Shared02.fact947 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1306 : ¬(TopologyByExample.TDSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact155 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1307 : ¬(T1Space (sp59)) :=
  propLogic30 _ _ _ Shared03.fact1180 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1308 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic30 _ _ _ Shared03.fact1168 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1309 : ¬(T2Space (sp59)) :=
  propLogic30 _ _ _ Shared03.fact1182 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1310 : TopologyByExample.DSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact432 Shared03.fact907 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1311 : TopologyByExample.WellFilteredSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact441 Shared03.fact909 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1312 : TopologyByExample.SoberSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact427 Shared03.fact908 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1313 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic26 _ _ _ Shared03.fact411 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1314 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact439 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1315 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact417 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1316 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact416 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1317 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact428 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1318 : ¬(CompactSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact423 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1319 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact415 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1320 : ¬(PrespectralSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact424 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1321 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact420 Shared03.fact1340 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1322 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact437 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1323 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic26 _ _ _ Shared03.fact442 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1324 : ¬(Finite (sp59)) :=
  propLogic26 _ _ _ Shared03.fact434 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1325 : ¬(Countable (sp59)) :=
  propLogic26 _ _ _ Shared03.fact431 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1326 : FirstCountableTopology (sp59) :=
  propLogic64 _ _ _ Shared03.fact436 Shared03.fact934 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1327 : SecondCountableTopology (sp59) :=
  propLogic64 _ _ _ Shared03.fact435 Shared03.fact933 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1328 : BaireSpace (sp59) :=
  propLogic64 _ _ _ Shared03.fact418 Shared01.fact377 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1329 : T0Space (sp59) :=
  propLogic64 _ _ _ Shared03.fact440 Shared03.fact161 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1330 : TopologyByExample.TDSpace (sp28) :=
  propLogic29 _ _ fact1258 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1331 : Nonempty (sp57) := by
  have h2923 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1020
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2923
  have h2922 : Nonempty (sp57) := inferInstance
  exact h2922
private theorem fact1332 : ¬(T1Space (sp28)) :=
  have _h2924 : Nonempty (sp57) := condition1331
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1333 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2927 : Nonempty (sp57) := condition1331
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1334 : ¬(T2Space (sp28)) :=
  have _h2930 : Nonempty (sp57) := condition1331
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1335 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic23 _ _ fact1262 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1336 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic23 _ _ fact1263 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1337 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic23 _ _ fact1264 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1338 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic23 _ _ fact1265 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1339 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic23 _ _ fact1266 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1340 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic23 _ _ fact1267 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1341 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic23 _ _ fact1268 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1342 : ¬(TopologyByExample.CoreCompactSpace (sp28)) :=
  propLogic23 _ _ fact1269 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1343 : CompactSpace (sp28) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1344 : ¬(LocallyCompactSpace (sp28)) :=
  propLogic23 _ _ fact1271 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1345 : ¬(PrespectralSpace (sp28)) :=
  propLogic23 _ _ fact1272 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1346 : TopologyByExample.CoherentSpace (sp28) :=
  propLogic29 _ _ fact1273 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1347 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic23 _ _ fact1274 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1348 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2959 : Nonempty (sp57) := condition1331
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1349 : ¬(Finite (sp28)) :=
  propLogic23 _ _ fact1276 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1350 : ¬(Countable (sp28)) :=
  propLogic23 _ _ fact1277 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1351 : FirstCountableTopology (sp28) :=
  propLogic29 _ _ fact1278 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1352 : SecondCountableTopology (sp28) :=
  propLogic29 _ _ fact1279 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1353 : BaireSpace (sp28) :=
  propLogic29 _ _ fact1280 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1354 : T0Space (sp28) :=
  propLogic29 _ _ fact1281 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1355 : ¬(TopologyByExample.TDSpace (sp33)) :=
  propLogic23 _ _ fact1306 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1356 : Nonempty (sp59) := by
  have h2977 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  let : Nonempty TopologyByExample.NatTopScottSpace := h2977
  have h2976 : Nonempty (sp59) := inferInstance
  exact h2976
private theorem fact1357 : ¬(T1Space (sp33)) :=
  have _h2978 : Nonempty (sp59) := condition1356
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1358 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h2981 : Nonempty (sp59) := condition1356
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1359 : ¬(T2Space (sp33)) :=
  have _h2984 : Nonempty (sp59) := condition1356
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1360 : TopologyByExample.DSpace (sp33) :=
  propLogic29 _ _ fact1310 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1361 : TopologyByExample.WellFilteredSpace (sp33) :=
  propLogic29 _ _ fact1311 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1362 : TopologyByExample.SoberSpace (sp33) :=
  propLogic29 _ _ fact1312 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1363 : ¬(AlexandrovDiscrete (sp33)) :=
  propLogic23 _ _ fact1313 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1364 : ¬(TopologyByExample.ScottTopologySpace (sp33)) :=
  propLogic23 _ _ fact1314 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1365 : ¬(TopologyByExample.BSpace (sp33)) :=
  propLogic23 _ _ fact1315 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1366 : ¬(TopologyByExample.CSpace (sp33)) :=
  propLogic23 _ _ fact1316 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1367 : ¬(TopologyByExample.CoreCompactSpace (sp33)) :=
  propLogic23 _ _ fact1317 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1368 : CompactSpace (sp33) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1369 : ¬(LocallyCompactSpace (sp33)) :=
  propLogic23 _ _ fact1319 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1370 : ¬(PrespectralSpace (sp33)) :=
  propLogic23 _ _ fact1320 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1371 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic29 _ _ fact1321 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1372 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic23 _ _ fact1322 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1373 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h3013 : Nonempty (sp59) := condition1356
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1374 : ¬(Finite (sp33)) :=
  propLogic23 _ _ fact1324 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1375 : ¬(Countable (sp33)) :=
  propLogic23 _ _ fact1325 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1376 : FirstCountableTopology (sp33) :=
  propLogic29 _ _ fact1326 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1377 : SecondCountableTopology (sp33) :=
  propLogic29 _ _ fact1327 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1378 : BaireSpace (sp33) :=
  propLogic29 _ _ fact1328 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1379 : T0Space (sp33) :=
  propLogic29 _ _ fact1329 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1380 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic23 _ _ fact466 («conditional_rule.closed-extension-t-d» (X := (sp11)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1381 : Nonempty (sp11) := by
  have h3031 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  let : Nonempty TopologyByExample.NatTopScottSpace := h3031
  have h3030 : Nonempty (sp11) := inferInstance
  exact h3030
private theorem fact1382 : ¬(T1Space (sp1)) :=
  have _h3032 : Nonempty (sp11) := condition1381
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp11)))
private theorem fact1383 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h3035 : Nonempty (sp11) := condition1381
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp11)))
private theorem fact1384 : ¬(T2Space (sp1)) :=
  have _h3038 : Nonempty (sp11) := condition1381
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp11)))
private theorem fact1385 : ¬(TopologyByExample.DSpace (sp1)) :=
  propLogic23 _ _ fact471 («conditional_rule.closed-extension-d-space» (X := (sp11)))
private theorem fact1386 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic23 _ _ fact473 («conditional_rule.closed-extension-well-filtered» (X := (sp11)))
private theorem fact1387 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic23 _ _ fact475 («conditional_rule.closed-extension-sober» (X := (sp11)))
private theorem fact1388 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic20 _ _ fact476 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp11)))
private theorem fact1389 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic33 _ _ _ fact478 («conditional_rule.closed-extension-scott» (X := (sp11)))
private theorem fact1390 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic23 _ _ fact480 («conditional_rule.closed-extension-b-space» (X := (sp11)))
private theorem fact1391 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic23 _ _ fact482 («conditional_rule.closed-extension-c-space» (X := (sp11)))
private theorem fact1392 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic29 _ _ fact484 («conditional_rule.closed-extension-core-compact» (X := (sp11)))
private theorem fact1393 : ¬(CompactSpace (sp1)) :=
  propLogic23 _ _ fact486 («conditional_rule.closed-extension-compact» (X := (sp11)))
private theorem fact1394 : LocallyCompactSpace (sp1) :=
  propLogic29 _ _ fact488 («conditional_rule.closed-extension-locally-compact» (X := (sp11)))
private theorem fact1395 : PrespectralSpace (sp1) :=
  propLogic29 _ _ fact490 («conditional_rule.closed-extension-compact-open-basis» (X := (sp11)))
private theorem fact1396 : TopologyByExample.CoherentSpace (sp1) :=
  propLogic29 _ _ fact492 («conditional_rule.closed-extension-coherent» (X := (sp11)))
private theorem fact1397 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic23 _ _ fact494 («conditional_rule.closed-extension-noetherian» (X := (sp11)))
private theorem fact1398 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h3067 : Nonempty (sp11) := condition1381
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp11)))
private theorem fact1399 : ¬(Finite (sp1)) :=
  propLogic23 _ _ fact496 («conditional_rule.closed-extension-finite» (X := (sp11)))
private theorem fact1400 : Countable (sp1) :=
  propLogic29 _ _ fact498 («conditional_rule.closed-extension-countable» (X := (sp11)))
private theorem fact1401 : FirstCountableTopology (sp1) :=
  propLogic29 _ _ fact500 («conditional_rule.closed-extension-first-countable» (X := (sp11)))
private theorem fact1402 : SecondCountableTopology (sp1) :=
  propLogic29 _ _ fact502 («conditional_rule.closed-extension-second-countable» (X := (sp11)))
private theorem fact1403 : BaireSpace (sp1) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp11)))
private theorem fact1404 : T0Space (sp1) :=
  propLogic29 _ _ fact506 («conditional_rule.closed-extension-t0» (X := (sp11)))
private theorem fact1405 : TopologyByExample.TDSpace (sp15) :=
  propLogic29 _ _ fact507 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1406 : Nonempty (sp39) := by
  have h3085 : Nonempty TopologyByExample.KhalimskyLine := condition337
  let : Nonempty TopologyByExample.KhalimskyLine := h3085
  have h3084 : Nonempty (sp39) := inferInstance
  exact h3084
private theorem fact1407 : ¬(T1Space (sp15)) :=
  have _h3086 : Nonempty (sp39) := condition1406
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact1408 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3089 : Nonempty (sp39) := condition1406
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact1409 : ¬(T2Space (sp15)) :=
  have _h3092 : Nonempty (sp39) := condition1406
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact1410 : ¬(TopologyByExample.DSpace (sp15)) :=
  propLogic23 _ _ fact470 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact1411 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic23 _ _ fact472 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact1412 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic23 _ _ fact474 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact1413 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic20 _ _ fact511 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact1414 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic33 _ _ _ fact477 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact1415 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic23 _ _ fact479 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact1416 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic23 _ _ fact481 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact1417 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic29 _ _ fact483 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact1418 : ¬(CompactSpace (sp15)) :=
  propLogic23 _ _ fact485 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact1419 : LocallyCompactSpace (sp15) :=
  propLogic29 _ _ fact487 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact1420 : PrespectralSpace (sp15) :=
  propLogic29 _ _ fact489 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact1421 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic29 _ _ fact491 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact1422 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic23 _ _ fact493 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact1423 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3121 : Nonempty (sp39) := condition1406
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact1424 : ¬(Finite (sp15)) :=
  propLogic23 _ _ fact513 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact1425 : Countable (sp15) :=
  propLogic29 _ _ fact497 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact1426 : FirstCountableTopology (sp15) :=
  propLogic29 _ _ fact499 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact1427 : SecondCountableTopology (sp15) :=
  propLogic29 _ _ fact501 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact1428 : BaireSpace (sp15) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact1429 : T0Space (sp15) :=
  propLogic29 _ _ fact505 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact1430 : ¬(TopologyByExample.TDSpace (sp12)) :=
  propLogic23 _ _ fact514 («conditional_rule.closed-extension-t-d» (X := (sp37)))
private theorem fact1431 : ¬(T1Space (sp12)) :=
  have _h3138 : Nonempty (sp37) := condition593
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp37)))
private theorem fact1432 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h3141 : Nonempty (sp37) := condition593
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp37)))
private theorem fact1433 : ¬(T2Space (sp12)) :=
  have _h3144 : Nonempty (sp37) := condition593
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp37)))
private theorem fact1434 : TopologyByExample.DSpace (sp12) :=
  propLogic29 _ _ fact518 («conditional_rule.closed-extension-d-space» (X := (sp37)))
private theorem fact1435 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic23 _ _ fact519 («conditional_rule.closed-extension-well-filtered» (X := (sp37)))
private theorem fact1436 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic23 _ _ fact520 («conditional_rule.closed-extension-sober» (X := (sp37)))
private theorem fact1437 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic20 _ _ fact521 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp37)))
private theorem fact1438 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic33 _ _ _ fact522 («conditional_rule.closed-extension-scott» (X := (sp37)))
private theorem fact1439 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic23 _ _ fact523 («conditional_rule.closed-extension-b-space» (X := (sp37)))
private theorem fact1440 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic23 _ _ fact524 («conditional_rule.closed-extension-c-space» (X := (sp37)))
private theorem fact1441 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic29 _ _ fact525 («conditional_rule.closed-extension-core-compact» (X := (sp37)))
private theorem fact1442 : ¬(CompactSpace (sp12)) :=
  propLogic23 _ _ fact526 («conditional_rule.closed-extension-compact» (X := (sp37)))
private theorem fact1443 : LocallyCompactSpace (sp12) :=
  propLogic29 _ _ fact527 («conditional_rule.closed-extension-locally-compact» (X := (sp37)))
private theorem fact1444 : PrespectralSpace (sp12) :=
  propLogic29 _ _ fact528 («conditional_rule.closed-extension-compact-open-basis» (X := (sp37)))
private theorem fact1445 : TopologyByExample.CoherentSpace (sp12) :=
  propLogic29 _ _ fact529 («conditional_rule.closed-extension-coherent» (X := (sp37)))
private theorem fact1446 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic23 _ _ fact530 («conditional_rule.closed-extension-noetherian» (X := (sp37)))
private theorem fact1447 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h3173 : Nonempty (sp37) := condition593
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp37)))
private theorem fact1448 : ¬(Finite (sp12)) :=
  propLogic23 _ _ fact532 («conditional_rule.closed-extension-finite» (X := (sp37)))
private theorem fact1449 : Countable (sp12) :=
  propLogic29 _ _ fact533 («conditional_rule.closed-extension-countable» (X := (sp37)))
private theorem fact1450 : FirstCountableTopology (sp12) :=
  propLogic29 _ _ fact534 («conditional_rule.closed-extension-first-countable» (X := (sp37)))
private theorem fact1451 : SecondCountableTopology (sp12) :=
  propLogic29 _ _ fact535 («conditional_rule.closed-extension-second-countable» (X := (sp37)))
private theorem fact1452 : BaireSpace (sp12) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp37)))
private theorem fact1453 : T0Space (sp12) :=
  propLogic29 _ _ fact537 («conditional_rule.closed-extension-t0» (X := (sp37)))
private theorem fact1454 : TopologyByExample.TDSpace (sp41) :=
  propLogic29 _ _ fact538 («conditional_rule.closed-extension-t-d» (X := (sp66)))
private theorem fact1455 : ¬(T1Space (sp41)) :=
  have _h3190 : Nonempty (sp66) := condition618
  propLogic17 _ («conditional_rule.closed-extension-not-t1» (X := (sp66)))
private theorem fact1456 : ¬(TopologyByExample.KCSpace (sp41)) :=
  have _h3193 : Nonempty (sp66) := condition618
  propLogic17 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp66)))
private theorem fact1457 : ¬(T2Space (sp41)) :=
  have _h3196 : Nonempty (sp66) := condition618
  propLogic17 _ («conditional_rule.closed-extension-not-t2» (X := (sp66)))
private theorem fact1458 : TopologyByExample.DSpace (sp41) :=
  propLogic29 _ _ fact542 («conditional_rule.closed-extension-d-space» (X := (sp66)))
private theorem fact1459 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic23 _ _ fact543 («conditional_rule.closed-extension-well-filtered» (X := (sp66)))
private theorem fact1460 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic23 _ _ fact544 («conditional_rule.closed-extension-sober» (X := (sp66)))
private theorem fact1461 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic20 _ _ fact545 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp66)))
private theorem fact1462 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic33 _ _ _ fact546 («conditional_rule.closed-extension-scott» (X := (sp66)))
private theorem fact1463 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic23 _ _ fact547 («conditional_rule.closed-extension-b-space» (X := (sp66)))
private theorem fact1464 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic23 _ _ fact548 («conditional_rule.closed-extension-c-space» (X := (sp66)))
private theorem fact1465 : TopologyByExample.CoreCompactSpace (sp41) :=
  propLogic29 _ _ fact549 («conditional_rule.closed-extension-core-compact» (X := (sp66)))
private theorem fact1466 : ¬(CompactSpace (sp41)) :=
  propLogic23 _ _ fact550 («conditional_rule.closed-extension-compact» (X := (sp66)))
private theorem fact1467 : LocallyCompactSpace (sp41) :=
  propLogic29 _ _ fact551 («conditional_rule.closed-extension-locally-compact» (X := (sp66)))
private theorem fact1468 : PrespectralSpace (sp41) :=
  propLogic29 _ _ fact552 («conditional_rule.closed-extension-compact-open-basis» (X := (sp66)))
private theorem fact1469 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic29 _ _ fact553 («conditional_rule.closed-extension-coherent» (X := (sp66)))
private theorem fact1470 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic23 _ _ fact554 («conditional_rule.closed-extension-noetherian» (X := (sp66)))
private theorem fact1471 : ¬(ZeroDimensionalSpace (sp41)) :=
  have _h3225 : Nonempty (sp66) := condition618
  propLogic17 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp66)))
private theorem fact1472 : ¬(Finite (sp41)) :=
  propLogic23 _ _ fact556 («conditional_rule.closed-extension-finite» (X := (sp66)))
private theorem fact1473 : Countable (sp41) :=
  propLogic29 _ _ fact557 («conditional_rule.closed-extension-countable» (X := (sp66)))
private theorem fact1474 : FirstCountableTopology (sp41) :=
  propLogic29 _ _ fact558 («conditional_rule.closed-extension-first-countable» (X := (sp66)))
private theorem fact1475 : SecondCountableTopology (sp41) :=
  propLogic29 _ _ fact559 («conditional_rule.closed-extension-second-countable» (X := (sp66)))
private theorem fact1476 : BaireSpace (sp41) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp66)))
private theorem fact1477 : T0Space (sp41) :=
  propLogic29 _ _ fact561 («conditional_rule.closed-extension-t0» (X := (sp66)))
private theorem fact1478 : TopologyByExample.DSpace (sp55) :=
  propLogic28 _ _ _ Shared03.fact907 Shared03.fact1272 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1479 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic28 _ _ _ Shared03.fact909 Shared01.fact373 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1480 : TopologyByExample.SoberSpace (sp55) :=
  propLogic28 _ _ _ Shared03.fact908 Shared01.fact367 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1481 : TopologyByExample.ScottTopologySpace (sp55) :=
  propLogic28 _ _ _ Shared03.fact1350 Shared03.fact1273 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1482 : BaireSpace (sp55) :=
  propLogic28 _ _ _ Shared01.fact377 Shared02.fact996 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1483 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic14 _ _ fact592 («conditional_rule.closed-extension-t-d» (X := (sp14)))
private theorem fact1484 : ¬(T1Space (sp2)) :=
  propLogic13 _ _ fact1483 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp2)))
private theorem fact1485 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic14 _ _ fact598 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1486 : ¬(TopologyByExample.KCSpace (sp2)) :=
  propLogic2 _ _ fact1485 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp2)))
private theorem fact1487 : TopologyByExample.PathPreconnectedSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp14)))
private theorem fact1488 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp14)) :=
  have _h3262 : Nonempty (sp37) := condition593
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp37)))
private theorem fact1489 : ¬(TopologyByExample.ArcConnectedSpace (sp2)) :=
  propLogic12 _ _ fact1488 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp14)))
private theorem fact1490 : ¬(T2Space (sp2)) :=
  propLogic41 _ _ _ fact1487 fact1489 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp2)))
private theorem fact1491 : TopologyByExample.DSpace (sp2) :=
  propLogic16 _ _ fact597 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1492 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic14 _ _ fact599 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1493 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic12 _ _ fact600 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1494 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic102 _ _ _ fact601 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1495 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic14 _ _ fact602 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1496 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic14 _ _ fact603 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1497 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic16 _ _ fact604 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1498 : CompactSpace (sp2) :=
  propLogic16 _ _ fact605 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1499 : LocallyCompactSpace (sp2) :=
  propLogic16 _ _ fact606 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1500 : PrespectralSpace (sp2) :=
  propLogic16 _ _ fact607 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1501 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic16 _ _ fact608 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1502 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic14 _ _ fact609 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1503 : PreconnectedSpace (sp2) :=
  propLogic1 _ _ fact1487 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp2)))
private theorem fact1504 : ¬(IndiscreteTopology (sp2)) :=
  propLogic2 _ _ fact1502 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp2)))
private theorem fact1505 : ¬(ZeroDimensionalSpace (sp2)) :=
  propLogic22 _ _ _ fact1503 fact1504 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp2)))
private theorem fact1506 : ¬(Finite (sp2)) :=
  propLogic14 _ _ fact611 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1507 : Countable (sp2) :=
  propLogic16 _ _ fact612 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1508 : FirstCountableTopology (sp2) :=
  propLogic16 _ _ fact613 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1509 : SecondCountableTopology (sp2) :=
  propLogic16 _ _ fact614 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1510 : BaireSpace (sp2) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1511 : T0Space (sp2) :=
  propLogic16 _ _ fact616 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1512 : TopologyByExample.TDSpace (sp20) :=
  propLogic16 _ _ fact617 («conditional_rule.closed-extension-t-d» (X := (sp44)))
private theorem fact1513 : TopologyByExample.PathPreconnectedSpace (sp20) :=
  propLogic15 _ («conditional_rule.closed-extension-path-connected» (X := (sp44)))
private theorem fact1514 : PreconnectedSpace (sp20) :=
  propLogic1 _ _ fact1513 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp20)))
private theorem fact1515 : TopologyByExample.HasIsolatedPoint (sp20) :=
  propLogic15 _ («conditional_rule.closed-extension-isolated-point» (X := (sp44)))
private theorem fact1516 : PreconnectedSpace (sp44) :=
  propLogic15 _ («conditional_rule.open-extension-connected» (X := (sp66)))
private theorem fact1517 : ¬(TotallyDisconnectedSpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact306 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1518 : ¬(TopologyByExample.HasDispersionPoint (sp44)) :=
  propLogic121 _ _ fact1517 («conditional_rule.open-extension-dispersion-point» (X := (sp66)))
private theorem fact1519 : ¬(CompletelyNormalSpace (sp66)) :=
  propLogic25 _ _ _ Shared02.fact291 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1520 : ¬(CompletelyNormalSpace (sp44)) :=
  propLogic23 _ _ fact1519 («conditional_rule.open-extension-completely-normal» (X := (sp66)))
private theorem fact1521 : ¬(TopologyByExample.BiconnectedSpace (sp44)) :=
  propLogic123 _ _ _ _ fact619 fact1518 fact1520 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp44)) (h1 := h1) (h3 := h3))
private theorem fact1522 : ¬(TopologyByExample.BiconnectedSpace (sp20)) :=
  propLogic32 _ _ _ fact1516 fact1521 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp44)))
private theorem fact1523 : ¬(Subsingleton (sp20)) :=
  propLogic13 _ _ fact1522 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp20)))
private theorem fact1524 : ¬(T1Space (sp20)) :=
  propLogic88 _ _ _ _ fact1514 fact1515 fact1523 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp20)))
private theorem fact1525 : ¬(TopologyByExample.WellFilteredSpace (sp20)) :=
  propLogic14 _ _ fact623 («conditional_rule.closed-extension-well-filtered» (X := (sp44)))
private theorem fact1526 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic2 _ _ fact1525 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp20)))
private theorem fact1527 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp44)) :=
  have _h3341 : Nonempty (sp66) := condition618
  propLogic17 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp66)))
private theorem fact1528 : ¬(TopologyByExample.ArcConnectedSpace (sp20)) :=
  propLogic12 _ _ fact1527 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp44)))
private theorem fact1529 : ¬(T2Space (sp20)) :=
  propLogic41 _ _ _ fact1513 fact1528 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp20)))
private theorem fact1530 : TopologyByExample.DSpace (sp20) :=
  propLogic16 _ _ fact622 («conditional_rule.closed-extension-d-space» (X := (sp44)))
private theorem fact1531 : ¬(TopologyByExample.SoberSpace (sp20)) :=
  propLogic14 _ _ fact624 («conditional_rule.closed-extension-sober» (X := (sp44)))
private theorem fact1532 : ¬(AlexandrovDiscrete (sp20)) :=
  propLogic12 _ _ fact625 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp44)))
private theorem fact1533 : ¬(TopologyByExample.ScottTopologySpace (sp20)) :=
  propLogic102 _ _ _ fact626 («conditional_rule.closed-extension-scott» (X := (sp44)))
private theorem fact1534 : ¬(TopologyByExample.BSpace (sp20)) :=
  propLogic14 _ _ fact627 («conditional_rule.closed-extension-b-space» (X := (sp44)))
private theorem fact1535 : ¬(TopologyByExample.CSpace (sp20)) :=
  propLogic14 _ _ fact628 («conditional_rule.closed-extension-c-space» (X := (sp44)))
private theorem fact1536 : TopologyByExample.CoreCompactSpace (sp20) :=
  propLogic16 _ _ fact629 («conditional_rule.closed-extension-core-compact» (X := (sp44)))
private theorem fact1537 : CompactSpace (sp20) :=
  propLogic16 _ _ fact630 («conditional_rule.closed-extension-compact» (X := (sp44)))
private theorem fact1538 : LocallyCompactSpace (sp20) :=
  propLogic16 _ _ fact631 («conditional_rule.closed-extension-locally-compact» (X := (sp44)))
private theorem fact1539 : PrespectralSpace (sp20) :=
  propLogic16 _ _ fact632 («conditional_rule.closed-extension-compact-open-basis» (X := (sp44)))
private theorem fact1540 : TopologyByExample.CoherentSpace (sp20) :=
  propLogic16 _ _ fact633 («conditional_rule.closed-extension-coherent» (X := (sp44)))
private theorem fact1541 : ¬(TopologicalSpace.NoetherianSpace (sp20)) :=
  propLogic14 _ _ fact634 («conditional_rule.closed-extension-noetherian» (X := (sp44)))
private theorem fact1542 : ¬(IndiscreteTopology (sp20)) :=
  propLogic2 _ _ fact1541 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp20)))
private theorem fact1543 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic22 _ _ _ fact1514 fact1542 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp20)))
private theorem fact1544 : ¬(Finite (sp20)) :=
  propLogic14 _ _ fact636 («conditional_rule.closed-extension-finite» (X := (sp44)))
private theorem fact1545 : Countable (sp20) :=
  propLogic16 _ _ fact637 («conditional_rule.closed-extension-countable» (X := (sp44)))
private theorem fact1546 : FirstCountableTopology (sp20) :=
  propLogic16 _ _ fact638 («conditional_rule.closed-extension-first-countable» (X := (sp44)))
private theorem fact1547 : SecondCountableTopology (sp20) :=
  propLogic16 _ _ fact639 («conditional_rule.closed-extension-second-countable» (X := (sp44)))
private theorem fact1548 : BaireSpace (sp20) :=
  propLogic15 _ («conditional_rule.closed-extension-baire» (X := (sp44)))
private theorem fact1549 : T0Space (sp20) :=
  propLogic16 _ _ fact641 («conditional_rule.closed-extension-t0» (X := (sp44)))
private theorem fact1550 : ¬(TopologyByExample.TDSpace (sp27)) :=
  propLogic23 _ _ Shared01.fact1081 («conditional_rule.open-extension-t-d» (X := (sp55)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1551 : Nonempty (sp55) := by
  have h3389 : Nonempty TopologyByExample.NatTopScottSpace := condition440
  let : Nonempty TopologyByExample.NatTopScottSpace := h3389
  have h3388 : Nonempty (sp55) := inferInstance
  exact h3388
private theorem fact1552 : ¬(T1Space (sp27)) :=
  have _h3390 : Nonempty (sp55) := condition1551
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (sp55)))
private theorem fact1553 : ¬(TopologyByExample.KCSpace (sp27)) :=
  have _h3393 : Nonempty (sp55) := condition1551
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (sp55)))
private theorem fact1554 : ¬(T2Space (sp27)) :=
  have _h3396 : Nonempty (sp55) := condition1551
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (sp55)))
private theorem fact1555 : TopologyByExample.DSpace (sp27) :=
  propLogic29 _ _ fact1478 («conditional_rule.open-extension-d-space» (X := (sp55)))
private theorem fact1556 : TopologyByExample.WellFilteredSpace (sp27) :=
  propLogic29 _ _ fact1479 («conditional_rule.open-extension-well-filtered» (X := (sp55)))
private theorem fact1557 : TopologyByExample.SoberSpace (sp27) :=
  propLogic29 _ _ fact1480 («conditional_rule.open-extension-sober» (X := (sp55)))
private theorem fact1558 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic23 _ _ Shared01.fact1067 («conditional_rule.open-extension-alexandrov» (X := (sp55)))
private theorem fact1559 : TopologyByExample.ScottTopologySpace (sp27) :=
  propLogic29 _ _ fact1481 («conditional_rule.open-extension-scott» (X := (sp55)))
private theorem fact1560 : TopologyByExample.BSpace (sp27) :=
  propLogic29 _ _ Shared01.fact1068 («conditional_rule.open-extension-b-space» (X := (sp55)))
private theorem fact1561 : TopologyByExample.CSpace (sp27) :=
  propLogic29 _ _ Shared01.fact1069 («conditional_rule.open-extension-c-space» (X := (sp55)))
private theorem fact1562 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic29 _ _ Shared01.fact1073 («conditional_rule.open-extension-core-compact» (X := (sp55)))
private theorem fact1563 : CompactSpace (sp27) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (sp55)))
private theorem fact1564 : LocallyCompactSpace (sp27) :=
  propLogic29 _ _ Shared01.fact1078 («conditional_rule.open-extension-locally-compact» (X := (sp55)))
private theorem fact1565 : PrespectralSpace (sp27) :=
  propLogic29 _ _ Shared01.fact1072 («conditional_rule.open-extension-compact-open-basis» (X := (sp55)))
private theorem fact1566 : TopologyByExample.CoherentSpace (sp27) :=
  propLogic29 _ _ Shared01.fact1070 («conditional_rule.open-extension-coherent» (X := (sp55)))
private theorem fact1567 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic23 _ _ Shared01.fact1079 («conditional_rule.open-extension-noetherian» (X := (sp55)))
private theorem fact1568 : ¬(ZeroDimensionalSpace (sp27)) :=
  have _h3425 : Nonempty (sp55) := condition1551
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp55)))
private theorem fact1569 : ¬(Finite (sp27)) :=
  propLogic23 _ _ Shared01.fact1075 («conditional_rule.open-extension-finite» (X := (sp55)))
private theorem fact1570 : Countable (sp27) :=
  propLogic29 _ _ Shared01.fact1074 («conditional_rule.open-extension-countable» (X := (sp55)))
private theorem fact1571 : FirstCountableTopology (sp27) :=
  propLogic29 _ _ Shared01.fact1076 («conditional_rule.open-extension-first-countable» (X := (sp55)))
private theorem fact1572 : SecondCountableTopology (sp27) :=
  propLogic29 _ _ Shared01.fact1080 («conditional_rule.open-extension-second-countable» (X := (sp55)))
private theorem fact1573 : BaireSpace (sp27) :=
  propLogic29 _ _ fact1482 («conditional_rule.open-extension-baire» (X := (sp55)))
private theorem fact1574 : T0Space (sp27) :=
  propLogic29 _ _ Shared01.fact1082 («conditional_rule.open-extension-t0» (X := (sp55)))
private theorem fact1575 : TopologyByExample.TDSpace (sp62) :=
  propLogic29 _ _ Shared01.fact369 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1576 : ¬(T1Space (sp62)) :=
  have _h3442 : Nonempty TopologyByExample.KhalimskyLine := condition337
  propLogic17 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1577 : ¬(TopologyByExample.KCSpace (sp62)) :=
  have _h3445 : Nonempty TopologyByExample.KhalimskyLine := condition337
  propLogic17 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1578 : ¬(T2Space (sp62)) :=
  have _h3448 : Nonempty TopologyByExample.KhalimskyLine := condition337
  propLogic17 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1579 : TopologyByExample.DSpace (sp62) :=
  propLogic29 _ _ Shared03.fact1272 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1580 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic29 _ _ Shared01.fact373 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1581 : TopologyByExample.SoberSpace (sp62) :=
  propLogic29 _ _ Shared01.fact367 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1582 : AlexandrovDiscrete (sp62) :=
  propLogic29 _ _ Shared03.fact197 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1583 : TopologyByExample.ScottTopologySpace (sp62) :=
  propLogic29 _ _ Shared03.fact1273 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1584 : TopologyByExample.BSpace (sp62) :=
  propLogic29 _ _ Shared03.fact1254 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1585 : TopologyByExample.CSpace (sp62) :=
  propLogic29 _ _ Shared03.fact1271 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1586 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic29 _ _ Shared03.fact199 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1587 : CompactSpace (sp62) :=
  propLogic15 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1588 : LocallyCompactSpace (sp62) :=
  propLogic29 _ _ Shared03.fact198 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1589 : PrespectralSpace (sp62) :=
  propLogic29 _ _ Shared03.fact1255 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1590 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic29 _ _ Shared02.fact954 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1591 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic23 _ _ Shared03.fact238 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1592 : ¬(ZeroDimensionalSpace (sp62)) :=
  have _h3477 : Nonempty TopologyByExample.KhalimskyLine := condition337
  propLogic17 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1593 : ¬(Finite (sp62)) :=
  propLogic23 _ _ Shared03.fact1259 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1594 : Countable (sp62) :=
  propLogic29 _ _ Shared03.fact211 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1595 : FirstCountableTopology (sp62) :=
  propLogic29 _ _ Shared03.fact1261 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1596 : SecondCountableTopology (sp62) :=
  propLogic29 _ _ Shared03.fact1275 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1597 : BaireSpace (sp62) :=
  propLogic29 _ _ Shared02.fact996 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1598 : T0Space (sp62) :=
  propLogic29 _ _ Shared03.fact261 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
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
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared03.fact1328, Shared03.fact1333, fact27, fact29, Shared03.fact1314, Shared03.fact1335, Shared03.fact1326, Shared03.fact1293, Shared03.fact1322, Shared03.fact1298, Shared03.fact1302, Shared03.fact1310, Shared03.fact1306, fact33, Shared03.fact1307, Shared03.fact1304, Shared03.fact1320, fact34, Shared03.fact1316, Shared03.fact1312, Shared03.fact1318, Shared03.fact1324, fact36⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared03.fact1328) (dec_false Shared03.fact1333) (dec_false fact27) (dec_false fact29) (dec_false Shared03.fact1314) (dec_false Shared03.fact1335) (dec_false Shared03.fact1326) (dec_false Shared03.fact1293) (dec_false Shared03.fact1322) (dec_false Shared03.fact1298) (dec_false Shared03.fact1302) (dec_true Shared03.fact1310) (dec_false Shared03.fact1306) (dec_true fact33) (dec_false Shared03.fact1307) (dec_false Shared03.fact1304) (dec_false Shared03.fact1320) (dec_false fact34) (dec_false Shared03.fact1316) (dec_false Shared03.fact1312) (dec_false Shared03.fact1318) (dec_false Shared03.fact1324) (dec_false fact36)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared03.fact1331, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared03.fact1532, Shared03.fact1535, fact39, fact41, Shared03.fact1524, Shared03.fact1536, Shared03.fact1530, Shared03.fact1508, Shared03.fact1528, Shared03.fact1509, Shared03.fact1510, Shared03.fact1518, Shared03.fact1512, fact43, Shared03.fact1513, Shared03.fact1511, Shared03.fact1527, fact45, Shared03.fact1525, Shared03.fact1519, Shared03.fact1526, Shared03.fact1529, fact47⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared03.fact1532) (dec_false Shared03.fact1535) (dec_false fact39) (dec_false fact41) (dec_true Shared03.fact1524) (dec_false Shared03.fact1536) (dec_false Shared03.fact1530) (dec_false Shared03.fact1508) (dec_false Shared03.fact1528) (dec_false Shared03.fact1509) (dec_false Shared03.fact1510) (dec_true Shared03.fact1518) (dec_false Shared03.fact1512) (dec_true fact43) (dec_false Shared03.fact1513) (dec_false Shared03.fact1511) (dec_false Shared03.fact1527) (dec_false fact45) (dec_false Shared03.fact1525) (dec_false Shared03.fact1519) (dec_false Shared03.fact1526) (dec_false Shared03.fact1529) (dec_false fact47)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared03.fact1533, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact48, fact49, fact38, fact40, Shared03.fact1115, Shared03.fact1123, Shared03.fact1121, Shared03.fact1107, Shared03.fact1119, Shared03.fact1108, Shared03.fact1109, Shared03.fact1113, Shared03.fact1111, fact42, Shared03.fact1112, Shared03.fact1110, Shared03.fact1118, fact44, Shared03.fact1116, Shared03.fact1114, Shared03.fact1117, Shared03.fact1120, fact46⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact48) (dec_true fact49) (dec_false fact38) (dec_false fact40) (dec_true Shared03.fact1115) (dec_false Shared03.fact1123) (dec_false Shared03.fact1121) (dec_false Shared03.fact1107) (dec_false Shared03.fact1119) (dec_false Shared03.fact1108) (dec_false Shared03.fact1109) (dec_true Shared03.fact1113) (dec_false Shared03.fact1111) (dec_true fact42) (dec_false Shared03.fact1112) (dec_false Shared03.fact1110) (dec_false Shared03.fact1118) (dec_false fact44) (dec_false Shared03.fact1116) (dec_false Shared03.fact1114) (dec_false Shared03.fact1117) (dec_false Shared03.fact1120) (dec_false fact46)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared03.fact1122, realises31⟩
-- 11111110000000010001000: sum(arens-space, kirch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness179 : (TopologyByExample.TDSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T1Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.KCSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (T2Space ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.DSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(Finite ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (Countable ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)))) := ⟨fact53, fact54, fact56, fact57, fact59, fact61, fact63, fact64, fact65, fact66, fact67, fact68, fact69, fact70, fact71, fact73, fact74, fact79, fact80, fact82, fact83, fact84, fact89⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises179 : Core.studyRow ((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)) = (fun i ↦ (557183 : Nat).testBit i.val) :=
  Core.mk_realises 557183 (dec_true fact53) (dec_true fact54) (dec_true fact56) (dec_true fact57) (dec_true fact59) (dec_true fact61) (dec_true fact63) (dec_false fact64) (dec_false fact65) (dec_false fact66) (dec_false fact67) (dec_false fact68) (dec_false fact69) (dec_false fact70) (dec_false fact71) (dec_true fact73) (dec_false fact74) (dec_false fact79) (dec_false fact80) (dec_true fact82) (dec_false fact83) (dec_false fact84) (dec_false fact89)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow179 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (557183 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)), inferInstance, fact91, realises179⟩
-- 10001000000101000000100: sum(long-ray, product(cofinite-naturals, non-coherent-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness230 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))))) := ⟨fact92, fact93, fact94, fact95, fact96, fact97, fact98, fact99, fact100, fact101, fact102, fact103, fact104, fact105, fact106, fact107, fact108, fact109, fact110, fact111, fact112, fact113, fact114⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises230 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))) = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  Core.mk_realises 1058833 (dec_true fact92) (dec_false fact93) (dec_false fact94) (dec_false fact95) (dec_true fact96) (dec_false fact97) (dec_false fact98) (dec_false fact99) (dec_false fact100) (dec_false fact101) (dec_false fact102) (dec_true fact103) (dec_false fact104) (dec_true fact105) (dec_false fact106) (dec_false fact107) (dec_false fact108) (dec_false fact109) (dec_false fact110) (dec_false fact111) (dec_true fact112) (dec_false fact113) (dec_false fact114)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow230 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058833 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NonCoherentAlexandrovSpace))), inferInstance, fact115, realises230⟩
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact116, fact117, fact118, fact119, fact120, fact121, fact122, fact123, fact124, fact125, fact126, fact127, fact128, fact129, fact130, fact131, fact132, fact133, fact134, fact135, fact136, fact137, fact138⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact116) (dec_true fact117) (dec_false fact118) (dec_false fact119) (dec_true fact120) (dec_false fact121) (dec_false fact122) (dec_false fact123) (dec_false fact124) (dec_false fact125) (dec_false fact126) (dec_true fact127) (dec_false fact128) (dec_true fact129) (dec_false fact130) (dec_false fact131) (dec_false fact132) (dec_false fact133) (dec_false fact134) (dec_false fact135) (dec_true fact136) (dec_false fact137) (dec_false fact138)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact139, realises231⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact140) (dec_false fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_true fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact163, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact187, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact188) (dec_true fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact211, realises283⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact212, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234, fact235, fact236⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact212) (dec_false fact215) (dec_false fact216) (dec_false fact217) (dec_true fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_false fact223) (dec_false fact224) (dec_true fact225) (dec_true fact226) (dec_true fact227) (dec_false fact228) (dec_true fact229) (dec_false fact230) (dec_false fact231) (dec_false fact232) (dec_false fact233) (dec_true fact234) (dec_false fact235) (dec_false fact236)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact237, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared03.fact1327, Shared03.fact1332, fact26, fact28, Shared03.fact1313, Shared03.fact1334, Shared03.fact1325, fact238, fact239, fact240, fact241, Shared03.fact1309, Shared03.fact1305, fact32, fact242, Shared03.fact1303, fact243, fact244, fact245, fact246, fact248, fact250, fact35⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared03.fact1327) (dec_false Shared03.fact1332) (dec_false fact26) (dec_false fact28) (dec_false Shared03.fact1313) (dec_false Shared03.fact1334) (dec_false Shared03.fact1325) (dec_false fact238) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true Shared03.fact1309) (dec_false Shared03.fact1305) (dec_true fact32) (dec_false fact242) (dec_false Shared03.fact1303) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_true fact248) (dec_true fact250) (dec_false fact35)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1330, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260, fact261, fact262, fact263, fact264, fact265, fact266, fact267, fact268, fact269, fact270, fact271, fact272, fact273⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact251) (dec_false fact252) (dec_false fact253) (dec_false fact254) (dec_true fact255) (dec_false fact256) (dec_false fact257) (dec_false fact258) (dec_false fact259) (dec_false fact260) (dec_false fact261) (dec_true fact262) (dec_false fact263) (dec_true fact264) (dec_false fact265) (dec_false fact266) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact271) (dec_true fact272) (dec_false fact273)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact274, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact275, fact276, fact277, fact278, fact280, fact282, fact284, fact285, fact287, fact289, fact291, fact293, fact295, fact297, fact299, fact301, fact303, fact304, fact305, fact307, fact309, fact311, fact313⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_false fact280) (dec_false fact282) (dec_false fact284) (dec_false fact285) (dec_false fact287) (dec_false fact289) (dec_false fact291) (dec_true fact293) (dec_false fact295) (dec_true fact297) (dec_true fact299) (dec_false fact301) (dec_false fact303) (dec_false fact304) (dec_false fact305) (dec_false fact307) (dec_true fact309) (dec_true fact311) (dec_false fact313)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact315, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact316, fact317, fact318, fact319, fact279, fact281, fact283, fact320, fact286, fact288, fact290, fact292, fact294, fact296, fact298, fact300, fact302, fact321, fact322, fact306, fact308, fact310, fact312⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact316) (dec_false fact317) (dec_false fact318) (dec_false fact319) (dec_false fact279) (dec_false fact281) (dec_false fact283) (dec_false fact320) (dec_false fact286) (dec_false fact288) (dec_false fact290) (dec_true fact292) (dec_false fact294) (dec_true fact296) (dec_true fact298) (dec_false fact300) (dec_false fact302) (dec_false fact321) (dec_false fact322) (dec_false fact306) (dec_true fact308) (dec_true fact310) (dec_false fact312)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact314, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact323, fact324, fact325, fact326, fact328, fact329, fact330, fact331, fact332, fact333, fact334, fact336, fact340, fact342, fact344, fact346, fact348, fact349, fact350, fact352, fact354, fact356, fact357⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact323) (dec_false fact324) (dec_false fact325) (dec_false fact326) (dec_true fact328) (dec_false fact329) (dec_false fact330) (dec_false fact331) (dec_false fact332) (dec_false fact333) (dec_false fact334) (dec_true fact336) (dec_false fact340) (dec_true fact342) (dec_true fact344) (dec_false fact346) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_false fact352) (dec_true fact354) (dec_true fact356) (dec_false fact357)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact359, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact360, fact361, fact362, fact363, fact364, fact365, fact366, fact367, fact368, fact369, fact370, fact371, fact372, fact373, fact374, fact375, fact376, fact377, fact378, fact379, fact380, fact381, fact382⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact360) (dec_false fact361) (dec_false fact362) (dec_false fact363) (dec_true fact364) (dec_false fact365) (dec_false fact366) (dec_false fact367) (dec_false fact368) (dec_false fact369) (dec_false fact370) (dec_true fact371) (dec_false fact372) (dec_true fact373) (dec_true fact374) (dec_false fact375) (dec_false fact376) (dec_false fact377) (dec_false fact378) (dec_false fact379) (dec_true fact380) (dec_true fact381) (dec_false fact382)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact383, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_false fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_false fact395) (dec_false fact396) (dec_false fact397) (dec_false fact398) (dec_true fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_true fact405) (dec_false fact406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact407, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨Shared02.fact943, fact408, fact409, fact410, Shared02.fact913, Shared02.fact949, Shared02.fact940, Shared02.fact886, Shared02.fact935, Shared02.fact893, Shared02.fact894, Shared02.fact905, fact411, Shared02.fact927, Shared02.fact902, Shared02.fact900, Shared02.fact932, fact412, Shared02.fact917, Shared02.fact909, Shared02.fact926, Shared02.fact937, fact413⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false Shared02.fact943) (dec_false fact408) (dec_false fact409) (dec_false fact410) (dec_true Shared02.fact913) (dec_false Shared02.fact949) (dec_false Shared02.fact940) (dec_false Shared02.fact886) (dec_false Shared02.fact935) (dec_false Shared02.fact893) (dec_false Shared02.fact894) (dec_false Shared02.fact905) (dec_false fact411) (dec_false Shared02.fact927) (dec_false Shared02.fact902) (dec_true Shared02.fact900) (dec_false Shared02.fact932) (dec_false fact412) (dec_false Shared02.fact917) (dec_false Shared02.fact909) (dec_true Shared02.fact926) (dec_true Shared02.fact937) (dec_false fact413)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, Shared02.fact947, realises373⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact414, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430, fact431, fact432, fact433, fact434, fact435, fact436, fact437⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact414) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_false fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_true fact427) (dec_false fact428) (dec_false fact429) (dec_true fact430) (dec_false fact431) (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_true fact435) (dec_true fact436) (dec_false fact437)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact438, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨Shared00.fact678, fact443, fact444, fact445, Shared00.fact645, Shared00.fact685, Shared00.fact675, Shared00.fact611, Shared00.fact669, Shared00.fact619, Shared00.fact621, Shared00.fact635, Shared00.fact628, Shared00.fact659, Shared00.fact631, Shared00.fact627, Shared00.fact665, fact446, Shared00.fact650, Shared00.fact640, Shared00.fact657, Shared00.fact672, fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false Shared00.fact678) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_true Shared00.fact645) (dec_false Shared00.fact685) (dec_false Shared00.fact675) (dec_false Shared00.fact611) (dec_false Shared00.fact669) (dec_false Shared00.fact619) (dec_false Shared00.fact621) (dec_false Shared00.fact635) (dec_true Shared00.fact628) (dec_false Shared00.fact659) (dec_false Shared00.fact631) (dec_true Shared00.fact627) (dec_false Shared00.fact665) (dec_false fact446) (dec_false Shared00.fact650) (dec_false Shared00.fact640) (dec_true Shared00.fact657) (dec_true Shared00.fact672) (dec_false fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, Shared00.fact682, realises382⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact52, fact51, fact55, fact50, fact58, fact60, fact62, fact451, fact452, fact456, fact455, fact457, fact460, fact454, fact461, fact72, fact462, fact78, fact464, fact81, fact458, fact465, fact88⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact52) (dec_true fact51) (dec_true fact55) (dec_true fact50) (dec_true fact58) (dec_true fact60) (dec_true fact62) (dec_false fact451) (dec_false fact452) (dec_false fact456) (dec_false fact455) (dec_false fact457) (dec_false fact460) (dec_false fact454) (dec_false fact461) (dec_true fact72) (dec_false fact462) (dec_false fact78) (dec_false fact464) (dec_true fact81) (dec_true fact458) (dec_true fact465) (dec_false fact88)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact90, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact466, fact467, fact468, fact469, fact471, fact473, fact475, fact476, fact478, fact480, fact482, fact484, fact486, fact488, fact490, fact492, fact494, fact495, fact496, fact498, fact500, fact502, fact504⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact471) (dec_false fact473) (dec_false fact475) (dec_false fact476) (dec_false fact478) (dec_false fact480) (dec_false fact482) (dec_true fact484) (dec_false fact486) (dec_true fact488) (dec_true fact490) (dec_true fact492) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact498) (dec_true fact500) (dec_true fact502) (dec_false fact504)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact506, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact507, fact508, fact509, fact510, fact470, fact472, fact474, fact511, fact477, fact479, fact481, fact483, fact485, fact487, fact489, fact491, fact493, fact512, fact513, fact497, fact499, fact501, fact503⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact507) (dec_false fact508) (dec_false fact509) (dec_false fact510) (dec_false fact470) (dec_false fact472) (dec_false fact474) (dec_false fact511) (dec_false fact477) (dec_false fact479) (dec_false fact481) (dec_true fact483) (dec_false fact485) (dec_true fact487) (dec_true fact489) (dec_true fact491) (dec_false fact493) (dec_false fact512) (dec_false fact513) (dec_true fact497) (dec_true fact499) (dec_true fact501) (dec_false fact503)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact505, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535, fact536⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_false fact517) (dec_true fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_true fact525) (dec_false fact526) (dec_true fact527) (dec_true fact528) (dec_true fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_true fact534) (dec_true fact535) (dec_false fact536)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact537, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact538, fact539, fact540, fact541, fact542, fact543, fact544, fact545, fact546, fact547, fact548, fact549, fact550, fact551, fact552, fact553, fact554, fact555, fact556, fact557, fact558, fact559, fact560⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact538) (dec_false fact539) (dec_false fact540) (dec_false fact541) (dec_true fact542) (dec_false fact543) (dec_false fact544) (dec_false fact545) (dec_false fact546) (dec_false fact547) (dec_false fact548) (dec_true fact549) (dec_false fact550) (dec_true fact551) (dec_true fact552) (dec_true fact553) (dec_false fact554) (dec_false fact555) (dec_false fact556) (dec_true fact557) (dec_true fact558) (dec_true fact559) (dec_false fact560)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact561, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact562, fact563, fact564, fact565, fact566, fact567, fact568, fact569, fact570, fact572, fact574, fact575, fact576, fact577, fact578, fact580, fact581, fact582, fact583, fact585, fact586, fact587, fact588⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact562) (dec_false fact563) (dec_false fact564) (dec_false fact565) (dec_false fact566) (dec_false fact567) (dec_false fact568) (dec_false fact569) (dec_true fact570) (dec_true fact572) (dec_true fact574) (dec_true fact575) (dec_false fact576) (dec_true fact577) (dec_true fact578) (dec_true fact580) (dec_false fact581) (dec_false fact582) (dec_false fact583) (dec_true fact585) (dec_true fact586) (dec_true fact587) (dec_false fact588)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact589, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact590, Shared03.fact1283, Shared03.fact1268, Shared03.fact1288, Shared03.fact1258, Shared03.fact1289, Shared03.fact1277, fact591, Shared03.fact1274, fact571, fact573, Shared03.fact1257, Shared03.fact1253, Shared03.fact1269, Shared03.fact1256, fact579, Shared03.fact1270, Shared03.fact1290, Shared03.fact1260, fact584, Shared03.fact1262, Shared03.fact1276, Shared03.fact1252⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact590) (dec_false Shared03.fact1283) (dec_false Shared03.fact1268) (dec_false Shared03.fact1288) (dec_false Shared03.fact1258) (dec_false Shared03.fact1289) (dec_false Shared03.fact1277) (dec_true fact591) (dec_true Shared03.fact1274) (dec_true fact571) (dec_true fact573) (dec_true Shared03.fact1257) (dec_false Shared03.fact1253) (dec_true Shared03.fact1269) (dec_true Shared03.fact1256) (dec_true fact579) (dec_false Shared03.fact1270) (dec_false Shared03.fact1290) (dec_false Shared03.fact1260) (dec_true fact584) (dec_true Shared03.fact1262) (dec_true Shared03.fact1276) (dec_false Shared03.fact1252)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared03.fact1278, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact592, fact594, fact595, fact596, fact597, fact598, fact599, fact600, fact601, fact602, fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact592) (dec_false fact594) (dec_false fact595) (dec_false fact596) (dec_true fact597) (dec_false fact598) (dec_false fact599) (dec_false fact600) (dec_false fact601) (dec_false fact602) (dec_false fact603) (dec_true fact604) (dec_true fact605) (dec_true fact606) (dec_true fact607) (dec_true fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_true fact612) (dec_true fact613) (dec_true fact614) (dec_false fact615)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact616, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact617, fact619, fact620, fact621, fact622, fact623, fact624, fact625, fact626, fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact617) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622) (dec_false fact623) (dec_false fact624) (dec_false fact625) (dec_false fact626) (dec_false fact627) (dec_false fact628) (dec_true fact629) (dec_true fact630) (dec_true fact631) (dec_true fact632) (dec_true fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_true fact637) (dec_true fact638) (dec_true fact639) (dec_false fact640)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact641, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact642, fact644, fact645, fact646, fact647, fact648, fact649, fact650, fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact660, fact661, fact662, fact663, fact664, fact665⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact642) (dec_false fact644) (dec_false fact645) (dec_false fact646) (dec_false fact647) (dec_false fact648) (dec_false fact649) (dec_false fact650) (dec_true fact651) (dec_true fact652) (dec_true fact653) (dec_true fact654) (dec_true fact655) (dec_true fact656) (dec_true fact657) (dec_true fact658) (dec_false fact659) (dec_false fact660) (dec_false fact661) (dec_true fact662) (dec_true fact663) (dec_true fact664) (dec_false fact665)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact666, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact667, fact669, fact670, fact671, fact672, fact673, fact674, fact675, fact676, fact677, fact678, fact679, fact680, fact681, fact682, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact667) (dec_false fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_false fact673) (dec_false fact674) (dec_true fact675) (dec_true fact676) (dec_true fact677) (dec_true fact678) (dec_true fact679) (dec_true fact680) (dec_true fact681) (dec_true fact682) (dec_true fact683) (dec_false fact684) (dec_false fact685) (dec_false fact686) (dec_true fact687) (dec_true fact688) (dec_true fact689) (dec_false fact690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact691, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared00.fact172, Shared00.fact179, Shared00.fact149, Shared00.fact180, Shared00.fact134, Shared00.fact183, Shared00.fact166, Shared00.fact75, Shared00.fact156, Shared00.fact89, Shared00.fact96, Shared00.fact124, Shared00.fact108, fact692, Shared00.fact110, Shared00.fact102, Shared00.fact153, Shared00.fact184, Shared00.fact140, Shared00.fact130, Shared00.fact146, Shared00.fact160, Shared00.fact90⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true Shared00.fact172) (dec_false Shared00.fact179) (dec_false Shared00.fact149) (dec_false Shared00.fact180) (dec_false Shared00.fact134) (dec_false Shared00.fact183) (dec_false Shared00.fact166) (dec_false Shared00.fact75) (dec_false Shared00.fact156) (dec_false Shared00.fact89) (dec_false Shared00.fact96) (dec_true Shared00.fact124) (dec_false Shared00.fact108) (dec_true fact692) (dec_false Shared00.fact110) (dec_false Shared00.fact102) (dec_false Shared00.fact153) (dec_false Shared00.fact184) (dec_false Shared00.fact140) (dec_false Shared00.fact130) (dec_false Shared00.fact146) (dec_false Shared00.fact160) (dec_true Shared00.fact90)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, Shared00.fact178, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared01.fact298, Shared01.fact303, Shared01.fact282, Shared01.fact304, Shared01.fact272, Shared01.fact307, Shared01.fact295, Shared01.fact225, Shared01.fact289, Shared01.fact228, Shared01.fact232, Shared01.fact255, Shared01.fact242, fact693, Shared01.fact246, Shared01.fact236, Shared01.fact286, Shared01.fact308, Shared01.fact276, Shared01.fact262, Shared01.fact279, Shared01.fact292, Shared01.fact229⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false Shared01.fact298) (dec_false Shared01.fact303) (dec_false Shared01.fact282) (dec_false Shared01.fact304) (dec_true Shared01.fact272) (dec_false Shared01.fact307) (dec_false Shared01.fact295) (dec_false Shared01.fact225) (dec_false Shared01.fact289) (dec_false Shared01.fact228) (dec_false Shared01.fact232) (dec_true Shared01.fact255) (dec_false Shared01.fact242) (dec_true fact693) (dec_false Shared01.fact246) (dec_false Shared01.fact236) (dec_false Shared01.fact286) (dec_false Shared01.fact308) (dec_false Shared01.fact276) (dec_false Shared01.fact262) (dec_false Shared01.fact279) (dec_false Shared01.fact292) (dec_true Shared01.fact229)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, Shared01.fact302, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704, fact705, fact706, fact707, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact695) (dec_false fact696) (dec_false fact697) (dec_false fact698) (dec_true fact699) (dec_true fact700) (dec_true fact701) (dec_false fact702) (dec_false fact703) (dec_false fact704) (dec_false fact705) (dec_true fact706) (dec_false fact707) (dec_true fact708) (dec_false fact709) (dec_false fact710) (dec_false fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_true fact717)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact718, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact719, fact722, fact723, fact724, fact726, fact728, fact729, fact730, fact731, fact732, fact733, fact734, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact748⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact719) (dec_false fact722) (dec_false fact723) (dec_false fact724) (dec_true fact726) (dec_true fact728) (dec_true fact729) (dec_false fact730) (dec_false fact731) (dec_false fact732) (dec_false fact733) (dec_true fact734) (dec_true fact736) (dec_true fact737) (dec_false fact738) (dec_false fact739) (dec_false fact740) (dec_false fact741) (dec_false fact742) (dec_false fact743) (dec_false fact744) (dec_false fact745) (dec_true fact748)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact749, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact750, fact751, fact752, fact753, fact754, fact755, fact756, fact757, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact750) (dec_false fact751) (dec_false fact752) (dec_false fact753) (dec_true fact754) (dec_true fact755) (dec_true fact756) (dec_false fact757) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_true fact761) (dec_true fact762) (dec_true fact763) (dec_false fact764) (dec_true fact766) (dec_false fact767) (dec_false fact768) (dec_false fact769) (dec_false fact770) (dec_false fact771) (dec_false fact772) (dec_true fact773)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact774, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared03.fact1300, Shared03.fact1299, Shared03.fact1294, fact775, fact725, fact727, fact30, Shared03.fact1292, Shared03.fact1321, Shared03.fact1297, Shared03.fact1301, Shared03.fact1308, fact735, fact31, Shared03.fact1296, fact765, Shared03.fact1319, Shared03.fact1295, Shared03.fact1315, Shared03.fact1311, Shared03.fact1317, Shared03.fact1323, fact747⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared03.fact1300) (dec_true Shared03.fact1299) (dec_true Shared03.fact1294) (dec_true fact775) (dec_true fact725) (dec_true fact727) (dec_true fact30) (dec_false Shared03.fact1292) (dec_false Shared03.fact1321) (dec_false Shared03.fact1297) (dec_false Shared03.fact1301) (dec_true Shared03.fact1308) (dec_true fact735) (dec_true fact31) (dec_false Shared03.fact1296) (dec_true fact765) (dec_false Shared03.fact1319) (dec_false Shared03.fact1295) (dec_false Shared03.fact1315) (dec_false Shared03.fact1311) (dec_false Shared03.fact1317) (dec_false Shared03.fact1323) (dec_true fact747)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared03.fact1329, realises629⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact776, fact778, fact779, fact780, fact781, fact782, fact783, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact776) (dec_false fact778) (dec_false fact779) (dec_false fact780) (dec_true fact781) (dec_false fact782) (dec_false fact783) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_true fact788) (dec_false fact789) (dec_true fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_false fact794) (dec_false fact795) (dec_false fact796) (dec_true fact797) (dec_false fact798) (dec_true fact799)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact800, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact801, fact802, fact803, fact804, fact805, fact806, fact807, fact808, fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805) (dec_true fact806) (dec_true fact807) (dec_false fact808) (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_true fact812) (dec_false fact813) (dec_true fact814) (dec_false fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_false fact820) (dec_true fact821) (dec_false fact822) (dec_true fact823)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact824, realises761⟩
-- 00000000000101010000101: closed-extension(sum(long-ray, real-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness825 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace)))) := ⟨fact825, fact827, fact828, fact829, fact830, fact831, fact832, fact833, fact834, fact835, fact836, fact837, fact838, fact839, fact840, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact848⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises825 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))) = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  Core.mk_realises 5285888 (dec_false fact825) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_false fact831) (dec_false fact832) (dec_false fact833) (dec_false fact834) (dec_false fact835) (dec_false fact836) (dec_true fact837) (dec_false fact838) (dec_true fact839) (dec_false fact840) (dec_true fact841) (dec_false fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_true fact846) (dec_false fact847) (dec_true fact848)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow825 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285888 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (TopologyByExample.RealScottSpace))), inferInstance, fact849, realises825⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact850, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact859, fact860, fact861, fact862, fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact850) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_true fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_false fact859) (dec_false fact860) (dec_false fact861) (dec_true fact862) (dec_false fact863) (dec_true fact864) (dec_false fact865) (dec_true fact866) (dec_false fact867) (dec_false fact868) (dec_false fact869) (dec_false fact870) (dec_true fact871) (dec_false fact872) (dec_true fact873)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact874, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact875, fact876, fact877, fact878, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886, fact887, fact888, fact889, fact890, fact891, fact892, fact893, fact894, fact895, fact896, fact897⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact875) (dec_false fact876) (dec_false fact877) (dec_false fact878) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886) (dec_false fact887) (dec_true fact888) (dec_false fact889) (dec_true fact890) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_false fact894) (dec_true fact895) (dec_false fact896) (dec_true fact897)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact898, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912, fact913, fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact899) (dec_false fact900) (dec_false fact901) (dec_false fact902) (dec_true fact903) (dec_true fact904) (dec_true fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910) (dec_false fact911) (dec_true fact912) (dec_false fact913) (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_false fact918) (dec_true fact919) (dec_false fact920) (dec_true fact921)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact922, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936, fact937, fact938, fact939, fact940, fact941, fact942, fact943, fact944, fact945⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact923) (dec_false fact924) (dec_false fact925) (dec_false fact926) (dec_true fact927) (dec_true fact928) (dec_true fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934) (dec_false fact935) (dec_true fact936) (dec_false fact937) (dec_true fact938) (dec_false fact939) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_true fact945)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact946, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact490, Shared03.fact473, Shared03.fact478, Shared03.fact472, Shared03.fact499, Shared03.fact507, Shared03.fact505, Shared03.fact477, Shared03.fact503, Shared03.fact484, Shared03.fact491, Shared03.fact495, Shared03.fact493, Shared03.fact494, Shared03.fact483, Shared03.fact492, Shared03.fact502, Shared03.fact482, Shared03.fact500, Shared03.fact498, Shared03.fact501, Shared03.fact504, Shared03.fact489⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact490) (dec_true Shared03.fact473) (dec_true Shared03.fact478) (dec_true Shared03.fact472) (dec_true Shared03.fact499) (dec_true Shared03.fact507) (dec_true Shared03.fact505) (dec_false Shared03.fact477) (dec_false Shared03.fact503) (dec_false Shared03.fact484) (dec_false Shared03.fact491) (dec_true Shared03.fact495) (dec_false Shared03.fact493) (dec_true Shared03.fact494) (dec_false Shared03.fact483) (dec_true Shared03.fact492) (dec_false Shared03.fact502) (dec_false Shared03.fact482) (dec_false Shared03.fact500) (dec_false Shared03.fact498) (dec_true Shared03.fact501) (dec_false Shared03.fact504) (dec_true Shared03.fact489)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact506, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961, fact962, fact963, fact964, fact965, fact966, fact967, fact968, fact969⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact947) (dec_false fact948) (dec_false fact949) (dec_false fact950) (dec_true fact951) (dec_true fact952) (dec_true fact953) (dec_false fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_true fact958) (dec_true fact959) (dec_true fact960) (dec_false fact961) (dec_true fact962) (dec_false fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_true fact969)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact970, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985, fact986, fact987, fact988, fact989, fact990, fact991, fact992, fact993⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact971) (dec_false fact972) (dec_false fact973) (dec_false fact974) (dec_false fact975) (dec_false fact976) (dec_false fact977) (dec_false fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_false fact983) (dec_false fact984) (dec_false fact985) (dec_false fact986) (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_true fact992) (dec_true fact993)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact994, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009, fact1010, fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_false fact998) (dec_true fact999) (dec_true fact1000) (dec_true fact1001) (dec_false fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_false fact1007) (dec_false fact1008) (dec_false fact1009) (dec_false fact1010) (dec_false fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_true fact1016) (dec_true fact1017)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1018, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1019, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033, fact1034, fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1019) (dec_false fact1023) (dec_false fact1024) (dec_false fact1025) (dec_false fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_false fact1031) (dec_false fact1032) (dec_false fact1033) (dec_true fact1034) (dec_false fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_false fact1039) (dec_false fact1040) (dec_false fact1041) (dec_true fact1042) (dec_true fact1043) (dec_true fact1044)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1045, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1046, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057, fact1058, fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1046) (dec_false fact1050) (dec_false fact1051) (dec_false fact1052) (dec_true fact1053) (dec_true fact1054) (dec_true fact1055) (dec_false fact1056) (dec_false fact1057) (dec_false fact1058) (dec_false fact1059) (dec_false fact1060) (dec_true fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_true fact1069) (dec_true fact1070) (dec_true fact1071)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1072, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1073, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081, fact1082, fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1073) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_false fact1079) (dec_false fact1080) (dec_false fact1081) (dec_false fact1082) (dec_false fact1083) (dec_false fact1084) (dec_true fact1085) (dec_false fact1086) (dec_true fact1087) (dec_false fact1088) (dec_false fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_true fact1094) (dec_true fact1095) (dec_true fact1096)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1097, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1098, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105, fact1106, fact1107, fact1108, fact1109, fact1110, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1098) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_false fact1104) (dec_false fact1105) (dec_false fact1106) (dec_false fact1107) (dec_false fact1108) (dec_false fact1109) (dec_true fact1110) (dec_false fact1111) (dec_true fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_true fact1119) (dec_true fact1120) (dec_true fact1121)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1122, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132, fact1133, fact1134, fact1135, fact1136, fact1137, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_true fact1127) (dec_true fact1128) (dec_true fact1129) (dec_false fact1130) (dec_false fact1131) (dec_false fact1132) (dec_false fact1133) (dec_true fact1134) (dec_false fact1135) (dec_true fact1136) (dec_false fact1137) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_false fact1141) (dec_false fact1142) (dec_true fact1143) (dec_true fact1144) (dec_true fact1145)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1146, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159, fact1160, fact1161, fact1162, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1147) (dec_false fact1148) (dec_false fact1149) (dec_false fact1150) (dec_true fact1151) (dec_true fact1152) (dec_true fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_false fact1157) (dec_true fact1158) (dec_false fact1159) (dec_true fact1160) (dec_false fact1161) (dec_false fact1162) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_true fact1167) (dec_true fact1168) (dec_true fact1169)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1170, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared03.fact449, Shared03.fact448, Shared03.fact464, Shared03.fact468, Shared03.fact461, Shared03.fact469, Shared03.fact466, Shared03.fact445, Shared03.fact465, Shared03.fact444, Shared03.fact450, Shared03.fact458, Shared03.fact454, Shared03.fact457, Shared03.fact443, Shared03.fact451, Shared03.fact462, Shared03.fact470, Shared03.fact463, Shared03.fact460, fact247, fact249, Shared03.fact447⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared03.fact449) (dec_true Shared03.fact448) (dec_false Shared03.fact464) (dec_false Shared03.fact468) (dec_true Shared03.fact461) (dec_true Shared03.fact469) (dec_true Shared03.fact466) (dec_false Shared03.fact445) (dec_false Shared03.fact465) (dec_false Shared03.fact444) (dec_false Shared03.fact450) (dec_true Shared03.fact458) (dec_false Shared03.fact454) (dec_true Shared03.fact457) (dec_false Shared03.fact443) (dec_false Shared03.fact451) (dec_false Shared03.fact462) (dec_false Shared03.fact470) (dec_false Shared03.fact463) (dec_false Shared03.fact460) (dec_true fact247) (dec_true fact249) (dec_true Shared03.fact447)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared03.fact467, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1171, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184, fact1185, fact1186, fact1187, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1171) (dec_false fact1173) (dec_false fact1174) (dec_false fact1175) (dec_true fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_false fact1182) (dec_true fact1183) (dec_false fact1184) (dec_true fact1185) (dec_true fact1186) (dec_false fact1187) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_false fact1191) (dec_true fact1192) (dec_true fact1193) (dec_true fact1194)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1195, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1196, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209, fact1210, fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1196) (dec_false fact1198) (dec_false fact1199) (dec_false fact1200) (dec_true fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_false fact1207) (dec_true fact1208) (dec_false fact1209) (dec_true fact1210) (dec_true fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_false fact1215) (dec_false fact1216) (dec_true fact1217) (dec_true fact1218) (dec_true fact1219)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1220, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1221, fact1222, fact1223, fact1224, fact1225, fact1227, fact1229, fact1230, fact1232, fact1234, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1249⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1221) (dec_false fact1222) (dec_false fact1223) (dec_false fact1224) (dec_true fact1225) (dec_true fact1227) (dec_true fact1229) (dec_false fact1230) (dec_false fact1232) (dec_false fact1234) (dec_false fact1236) (dec_true fact1237) (dec_false fact1238) (dec_true fact1239) (dec_true fact1240) (dec_false fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_true fact1247) (dec_true fact1249)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1250, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1251, fact1252, fact1253, fact1254, fact327, fact1226, fact1228, fact1255, fact1231, fact1233, fact1235, fact335, fact339, fact341, fact343, fact345, fact347, fact1256, fact1257, fact351, fact353, fact355, fact1248⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact327) (dec_true fact1226) (dec_true fact1228) (dec_false fact1255) (dec_false fact1231) (dec_false fact1233) (dec_false fact1235) (dec_true fact335) (dec_false fact339) (dec_true fact341) (dec_true fact343) (dec_false fact345) (dec_false fact347) (dec_false fact1256) (dec_false fact1257) (dec_false fact351) (dec_true fact353) (dec_true fact355) (dec_true fact1248)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact358, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1258, fact1259, fact1260, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1258) (dec_false fact1259) (dec_false fact1260) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_false fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_false fact1271) (dec_false fact1272) (dec_true fact1273) (dec_false fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_true fact1278) (dec_true fact1279) (dec_true fact1280)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1281, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1282, fact1283, fact1284, fact1285, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1282) (dec_false fact1283) (dec_false fact1284) (dec_false fact1285) (dec_true fact1286) (dec_false fact1287) (dec_false fact1288) (dec_false fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_false fact1296) (dec_true fact1297) (dec_false fact1298) (dec_false fact1299) (dec_false fact1300) (dec_false fact1301) (dec_true fact1302) (dec_true fact1303) (dec_true fact1304)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1305, realises953⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1306, fact1307, fact1308, fact1309, fact1310, fact1311, fact1312, fact1313, fact1314, fact1315, fact1316, fact1317, fact1318, fact1319, fact1320, fact1321, fact1322, fact1323, fact1324, fact1325, fact1326, fact1327, fact1328⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1306) (dec_false fact1307) (dec_false fact1308) (dec_false fact1309) (dec_true fact1310) (dec_true fact1311) (dec_true fact1312) (dec_false fact1313) (dec_false fact1314) (dec_false fact1315) (dec_false fact1316) (dec_false fact1317) (dec_false fact1318) (dec_false fact1319) (dec_false fact1320) (dec_true fact1321) (dec_false fact1322) (dec_false fact1323) (dec_false fact1324) (dec_false fact1325) (dec_true fact1326) (dec_true fact1327) (dec_true fact1328)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1329, realises955⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1330, fact1332, fact1333, fact1334, fact1335, fact1336, fact1337, fact1338, fact1339, fact1340, fact1341, fact1342, fact1343, fact1344, fact1345, fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1330) (dec_false fact1332) (dec_false fact1333) (dec_false fact1334) (dec_false fact1335) (dec_false fact1336) (dec_false fact1337) (dec_false fact1338) (dec_false fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact1343) (dec_false fact1344) (dec_false fact1345) (dec_true fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_true fact1351) (dec_true fact1352) (dec_true fact1353)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1354, realises960⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1355, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368, fact1369, fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1355) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_true fact1360) (dec_true fact1361) (dec_true fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_false fact1366) (dec_false fact1367) (dec_true fact1368) (dec_false fact1369) (dec_false fact1370) (dec_true fact1371) (dec_false fact1372) (dec_false fact1373) (dec_false fact1374) (dec_false fact1375) (dec_true fact1376) (dec_true fact1377) (dec_true fact1378)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1379, realises963⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1380, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392, fact1393, fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1380) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_false fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_false fact1390) (dec_false fact1391) (dec_true fact1392) (dec_false fact1393) (dec_true fact1394) (dec_true fact1395) (dec_true fact1396) (dec_false fact1397) (dec_false fact1398) (dec_false fact1399) (dec_true fact1400) (dec_true fact1401) (dec_true fact1402) (dec_true fact1403)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1404, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1405, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416, fact1417, fact1418, fact1419, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1405) (dec_false fact1407) (dec_false fact1408) (dec_false fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_false fact1414) (dec_false fact1415) (dec_false fact1416) (dec_true fact1417) (dec_false fact1418) (dec_true fact1419) (dec_true fact1420) (dec_true fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_true fact1425) (dec_true fact1426) (dec_true fact1427) (dec_true fact1428)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1429, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441, fact1442, fact1443, fact1444, fact1445, fact1446, fact1447, fact1448, fact1449, fact1450, fact1451, fact1452⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1430) (dec_false fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_false fact1439) (dec_false fact1440) (dec_true fact1441) (dec_false fact1442) (dec_true fact1443) (dec_true fact1444) (dec_true fact1445) (dec_false fact1446) (dec_false fact1447) (dec_false fact1448) (dec_true fact1449) (dec_true fact1450) (dec_true fact1451) (dec_true fact1452)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1453, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1463, fact1464, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470, fact1471, fact1472, fact1473, fact1474, fact1475, fact1476⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_false fact1461) (dec_false fact1462) (dec_false fact1463) (dec_false fact1464) (dec_true fact1465) (dec_false fact1466) (dec_true fact1467) (dec_true fact1468) (dec_true fact1469) (dec_false fact1470) (dec_false fact1471) (dec_false fact1472) (dec_true fact1473) (dec_true fact1474) (dec_true fact1475) (dec_true fact1476)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1477, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared01.fact1081, Shared01.fact1083, Shared01.fact1077, Shared01.fact1084, fact1478, fact1479, fact1480, Shared01.fact1067, fact1481, Shared01.fact1068, Shared01.fact1069, Shared01.fact1073, Shared01.fact1071, Shared01.fact1078, Shared01.fact1072, Shared01.fact1070, Shared01.fact1079, Shared01.fact1085, Shared01.fact1075, Shared01.fact1074, Shared01.fact1076, Shared01.fact1080, fact1482⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared01.fact1081) (dec_false Shared01.fact1083) (dec_false Shared01.fact1077) (dec_false Shared01.fact1084) (dec_true fact1478) (dec_true fact1479) (dec_true fact1480) (dec_false Shared01.fact1067) (dec_true fact1481) (dec_true Shared01.fact1068) (dec_true Shared01.fact1069) (dec_true Shared01.fact1073) (dec_false Shared01.fact1071) (dec_true Shared01.fact1078) (dec_true Shared01.fact1072) (dec_true Shared01.fact1070) (dec_false Shared01.fact1079) (dec_false Shared01.fact1085) (dec_false Shared01.fact1075) (dec_true Shared01.fact1074) (dec_true Shared01.fact1076) (dec_true Shared01.fact1080) (dec_true fact1482)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared01.fact1082, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared01.fact369, Shared03.fact1282, Shared03.fact1267, Shared03.fact1287, Shared03.fact1272, Shared01.fact373, Shared01.fact367, Shared03.fact197, Shared03.fact1273, Shared03.fact1254, Shared03.fact1271, Shared03.fact199, Shared03.fact192, Shared03.fact198, Shared03.fact1255, Shared02.fact954, Shared03.fact238, Shared03.fact1266, Shared03.fact1259, Shared03.fact211, Shared03.fact1261, Shared03.fact1275, Shared02.fact996⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared01.fact369) (dec_false Shared03.fact1282) (dec_false Shared03.fact1267) (dec_false Shared03.fact1287) (dec_true Shared03.fact1272) (dec_true Shared01.fact373) (dec_true Shared01.fact367) (dec_true Shared03.fact197) (dec_true Shared03.fact1273) (dec_true Shared03.fact1254) (dec_true Shared03.fact1271) (dec_true Shared03.fact199) (dec_false Shared03.fact192) (dec_true Shared03.fact198) (dec_true Shared03.fact1255) (dec_true Shared02.fact954) (dec_false Shared03.fact238) (dec_false Shared03.fact1266) (dec_false Shared03.fact1259) (dec_true Shared03.fact211) (dec_true Shared03.fact1261) (dec_true Shared03.fact1275) (dec_true Shared02.fact996)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact261, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1483, fact1484, fact1486, fact1490, fact1491, fact1485, fact1492, fact1493, fact1494, fact1495, fact1496, fact1497, fact1498, fact1499, fact1500, fact1501, fact1502, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1483) (dec_false fact1484) (dec_false fact1486) (dec_false fact1490) (dec_true fact1491) (dec_false fact1485) (dec_false fact1492) (dec_false fact1493) (dec_false fact1494) (dec_false fact1495) (dec_false fact1496) (dec_true fact1497) (dec_true fact1498) (dec_true fact1499) (dec_true fact1500) (dec_true fact1501) (dec_false fact1502) (dec_false fact1505) (dec_false fact1506) (dec_true fact1507) (dec_true fact1508) (dec_true fact1509) (dec_true fact1510)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1511, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1512, fact1524, fact1526, fact1529, fact1530, fact1525, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1543, fact1544, fact1545, fact1546, fact1547, fact1548⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1512) (dec_false fact1524) (dec_false fact1526) (dec_false fact1529) (dec_true fact1530) (dec_false fact1525) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_false fact1534) (dec_false fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_true fact1539) (dec_true fact1540) (dec_false fact1541) (dec_false fact1543) (dec_false fact1544) (dec_true fact1545) (dec_true fact1546) (dec_true fact1547) (dec_true fact1548)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1549, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1550, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569, fact1570, fact1571, fact1572, fact1573⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1550) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_true fact1555) (dec_true fact1556) (dec_true fact1557) (dec_false fact1558) (dec_true fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562) (dec_true fact1563) (dec_true fact1564) (dec_true fact1565) (dec_true fact1566) (dec_false fact1567) (dec_false fact1568) (dec_false fact1569) (dec_true fact1570) (dec_true fact1571) (dec_true fact1572) (dec_true fact1573)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1574, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593, fact1594, fact1595, fact1596, fact1597⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_true fact1579) (dec_true fact1580) (dec_true fact1581) (dec_true fact1582) (dec_true fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586) (dec_true fact1587) (dec_true fact1588) (dec_true fact1589) (dec_true fact1590) (dec_false fact1591) (dec_false fact1592) (dec_false fact1593) (dec_true fact1594) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1598, realises1098⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
