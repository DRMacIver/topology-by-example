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
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Spaces.CountableCoreExampleBranches
public import TopologyByExample.Spaces.CountableCoreProfile
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DuplicateBranchSpace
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
private noncomputable abbrev sp0 := (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)
private noncomputable abbrev sp1 := TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp2 := TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private noncomputable abbrev sp3 := TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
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
private noncomputable abbrev sp16 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))
private noncomputable abbrev sp17 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp18 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))
private noncomputable abbrev sp19 := TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp20 := (TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))
private noncomputable abbrev sp21 := TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
private noncomputable abbrev sp22 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))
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
private noncomputable abbrev sp36 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp37 := TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp38 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp39 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))
private noncomputable abbrev sp40 := (TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))
private noncomputable abbrev sp41 := (TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp42 := TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp43 := (TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))
private noncomputable abbrev sp44 := (TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)
private noncomputable abbrev sp45 := TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))
private noncomputable abbrev sp46 := (OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)
private noncomputable abbrev sp47 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))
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
private noncomputable abbrev sp61 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp62 := (TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)
private noncomputable abbrev sp63 := (TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)
private noncomputable abbrev sp64 := TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)
private noncomputable abbrev sp65 := (TopologyByExample.ArensSpace) ⊕ (TopologyByExample.KirchSpace)
private noncomputable abbrev sp66 := TopologyByExample.ClosedExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp67 := TopologyByExample.OpenExtension (TopologyByExample.LongRay)
private noncomputable abbrev sp68 := (TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp69 := (TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp70 := (TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)
private noncomputable abbrev sp71 := OnePoint TopologyByExample.OpenLongRay
private noncomputable abbrev sp72 := TopologyByExample.LineWithOrigins Bool
private theorem fact0 : TopologyByExample.TDSpace (sp11) :=
  propLogic80 _ _ _ Shared01.fact1309 Shared02.fact635 («conditional_rule.sum-t-d» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact1 : ¬(T1Space (sp11)) :=
  propLogic28 _ _ _ Shared02.fact638 («conditional_rule.sum-t1» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact2 : ¬(TopologyByExample.KCSpace (sp11)) :=
  propLogic14 _ _ _ Shared00.fact351 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact3 : ¬(T2Space (sp11)) :=
  propLogic14 _ _ _ Shared00.fact355 («conditional_rule.sum-t2» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact4 : TopologyByExample.DSpace (sp11) :=
  propLogic80 _ _ _ Shared02.fact1408 Shared02.fact622 («conditional_rule.sum-d-space» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact5 : TopologyByExample.WellFilteredSpace (sp11) :=
  propLogic80 _ _ _ Shared00.fact356 Shared02.fact639 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact6 : ¬(TopologyByExample.SoberSpace (sp11)) :=
  propLogic28 _ _ _ Shared02.fact633 («conditional_rule.sum-sober» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact7 : ¬(AlexandrovDiscrete (sp11)) :=
  propLogic14 _ _ _ Shared00.fact332 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact8 : ¬(TopologyByExample.ScottTopologySpace (sp11)) :=
  propLogic14 _ _ _ Shared00.fact352 («conditional_rule.sum-scott» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact9 : ¬(TopologyByExample.BSpace (sp11)) :=
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact10 : ¬(TopologyByExample.CSpace (sp11)) :=
  propLogic14 _ _ _ Shared00.fact337 («conditional_rule.sum-c-space» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact11 : ¬(TopologyByExample.CoreCompactSpace (sp11)) :=
  propLogic28 _ _ _ Shared02.fact619 («conditional_rule.sum-core-compact» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact12 : ¬(CompactSpace (sp11)) :=
  propLogic14 _ _ _ Shared02.fact1391 («conditional_rule.sum-compact» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact13 : ¬(LocallyCompactSpace (sp11)) :=
  propLogic28 _ _ _ Shared02.fact627 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact14 : ¬(PrespectralSpace (sp11)) :=
  propLogic14 _ _ _ Shared02.fact1394 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact15 : ¬(TopologyByExample.CoherentSpace (sp11)) :=
  propLogic14 _ _ _ Shared02.fact1386 («conditional_rule.sum-coherent» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact16 : ¬(TopologicalSpace.NoetherianSpace (sp11)) :=
  propLogic14 _ _ _ Shared02.fact1415 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact17 : ¬(ZeroDimensionalSpace (sp11)) :=
  propLogic14 _ _ _ Shared00.fact357 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact18 : ¬(Finite (sp11)) :=
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.sum-finite» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact19 : ¬(Countable (sp11)) :=
  propLogic14 _ _ _ Shared02.fact1404 («conditional_rule.sum-countable» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact20 : ¬(FirstCountableTopology (sp11)) :=
  propLogic28 _ _ _ Shared02.fact626 («conditional_rule.sum-first-countable» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact21 : ¬(SecondCountableTopology (sp11)) :=
  propLogic28 _ _ _ Shared02.fact631 («conditional_rule.sum-second-countable» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact22 : ¬(BaireSpace (sp11)) :=
  propLogic28 _ _ _ Shared02.fact608 («conditional_rule.sum-baire» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
private theorem fact23 : T0Space (sp11) :=
  propLogic80 _ _ _ Shared02.fact1425 Shared02.fact637 («conditional_rule.sum-t0» (X := (sp72)) (Y := (TopologyByExample.OpenExtension (TopologyByExample.UltrafilterTopology (Filter.hyperfilter ℕ)))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition24 : Nonempty (sp72) := by
  have h52 : Nontrivial Bool := inferInstance
  let : Nontrivial Bool := h52
  have h53 : Nonempty Bool := (by
    let I := Bool
    let h_nontrivial := h52
    exact (inferInstance))
  let : Nonempty Bool := h53
  have h51 : Nonempty (sp72) := (by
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
  have _h54 : Nonempty (sp72) := condition24
  have _h56 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic62 _ _ _ Shared00.fact351 («conditional_rule.product-kc-space-factors» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact27 : ¬(TopologyByExample.KCSpace (sp24)) :=
  propLogic15 _ _ _ fact26 («conditional_rule.sum-kc-space» (X := (sp71)) (Y := (sp53)))
private theorem fact28 : ¬(T2Space (sp53)) :=
  have _h61 : Nonempty (sp72) := condition24
  have _h62 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic14 _ _ _ Shared00.fact355 («conditional_rule.product-t2» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact29 : ¬(T2Space (sp24)) :=
  propLogic15 _ _ _ fact28 («conditional_rule.sum-t2» (X := (sp71)) (Y := (sp53)))
private theorem fact30 : ¬(TopologyByExample.WellFilteredSpace (sp53)) :=
  have _h67 : Nonempty (sp72) := condition24
  have _h68 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic59 _ _ _ _ _ Shared03.fact1083 («conditional_rule.product-well-filtered-transfers» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact31 : ¬(TopologyByExample.WellFilteredSpace (sp24)) :=
  propLogic15 _ _ _ fact30 («conditional_rule.sum-well-filtered» (X := (sp71)) (Y := (sp53)))
private theorem fact32 : ¬(TopologyByExample.SoberSpace (sp53)) :=
  have _h73 : Nonempty (sp72) := condition24
  have _h74 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic28 _ _ _ Shared03.fact1084 («conditional_rule.product-sober» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact33 : ¬(TopologyByExample.SoberSpace (sp24)) :=
  propLogic15 _ _ _ fact32 («conditional_rule.sum-sober» (X := (sp71)) (Y := (sp53)))
private theorem fact34 : ¬(LocallyPathConnectedSpace (sp71)) := TopologyByExample.LongCircle.not_locallyPathConnectedSpace
private theorem fact35 : ¬(AlexandrovDiscrete (sp71)) :=
  propLogic1 _ _ fact34 (fun _ ↦ «conditional_rule.alexandrov-implies-locally-path-connected» (X := (sp71)))
private theorem fact36 : ¬(AlexandrovDiscrete (sp24)) :=
  propLogic22 _ _ _ fact35 («conditional_rule.sum-alexandrov» (X := (sp71)) (Y := (sp53)))
private theorem fact37 : ¬(TopologyByExample.ScottTopologySpace (sp71)) :=
  propLogic36 _ _ _ Shared01.fact1308 fact35 (fun _ _ ↦ «conditional_rule.t-d-scott-implies-alexandrov» (X := (sp71)))
private theorem fact38 : ¬(TopologyByExample.ScottTopologySpace (sp24)) :=
  propLogic22 _ _ _ fact37 («conditional_rule.sum-scott» (X := (sp71)) (Y := (sp53)))
private theorem fact39 : FirstCountableTopology TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instFirstCountableTopology
private theorem fact40 : TopologyByExample.KCSpace (sp71) :=
  propLogic110 _ _ _ _ _ _ _ _ _ _ Shared01.fact1295 fact39 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact41 : TopologyByExample.PathPreconnectedSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instPathPreconnectedSpace
private theorem fact42 : PreconnectedSpace TopologyByExample.OpenLongRay :=
  propLogic7 _ _ fact41 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (TopologyByExample.OpenLongRay)))
private theorem fact43 : ¬(PerfectlyNormalSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_perfectlyNormalSpace
private theorem fact44 : ¬(IndiscreteTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact43 (fun _ ↦ «conditional_rule.indiscrete-perfectly-normal» (X := (TopologyByExample.OpenLongRay)))
private theorem fact45 : ¬(ZeroDimensionalSpace TopologyByExample.OpenLongRay) :=
  propLogic32 _ _ _ fact42 fact44 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (TopologyByExample.OpenLongRay)))
private theorem fact46 : ¬(ZeroDimensionalSpace (sp71)) :=
  propLogic24 _ _ fact45 («conditional_rule.one-point-compactification-zero-dimensional» (X := (TopologyByExample.OpenLongRay)))
private theorem fact47 : ¬(PrespectralSpace (sp71)) :=
  propLogic4 _ _ _ fact40 fact46 (fun _ _ ↦ «conditional_rule.kc-compact-open-basis-implies-zero-dimensional» (X := (sp71)))
private theorem fact48 : ¬(TopologyByExample.BSpace (sp71)) :=
  propLogic1 _ _ fact47 (fun _ ↦ «conditional_rule.b-space-implies-compact-open-basis» (X := (sp71)))
private theorem fact49 : ¬(TopologyByExample.BSpace (sp24)) :=
  propLogic22 _ _ _ fact48 («conditional_rule.sum-b-space» (X := (sp71)) (Y := (sp53)))
private theorem fact50 : ¬(TopologyByExample.CSpace (sp71)) :=
  propLogic36 _ _ _ Shared01.fact1308 fact35 (fun _ _ ↦ «conditional_rule.t-d-c-space-implies-alexandrov» (X := (sp71)))
private theorem fact51 : ¬(TopologyByExample.CSpace (sp24)) :=
  propLogic22 _ _ _ fact50 («conditional_rule.sum-c-space» (X := (sp71)) (Y := (sp53)))
private theorem fact52 : ¬(CompactSpace (sp53)) :=
  have _h107 : Nonempty (sp72) := condition24
  have _h108 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic14 _ _ _ Shared02.fact1391 («conditional_rule.product-compact» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact53 : ¬(CompactSpace (sp24)) :=
  propLogic15 _ _ _ fact52 («conditional_rule.sum-compact» (X := (sp71)) (Y := (sp53)))
private theorem fact54 : TopologyByExample.SoberSpace (sp71) :=
  propLogic53 _ _ _ _ _ _ _ _ _ _ Shared01.fact1295 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact55 : LocallyCompactSpace (sp71) :=
  propLogic33 _ _ _ fact54 Shared01.fact1301 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (sp71)))
private theorem fact56 : LocallyCompactSpace (sp53) :=
  propLogic18 _ _ _ Shared02.fact1397 Shared03.fact850 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact57 : LocallyCompactSpace (sp24) :=
  propLogic19 _ _ _ fact55 fact56 («conditional_rule.sum-locally-compact» (X := (sp71)) (Y := (sp53)))
private theorem fact58 : ¬(PrespectralSpace (sp24)) :=
  propLogic22 _ _ _ fact47 («conditional_rule.sum-compact-open-basis» (X := (sp71)) (Y := (sp53)))
private theorem fact59 : ¬(TopologyByExample.CoherentSpace (sp53)) :=
  have _h123 : Nonempty (sp72) := condition24
  have _h124 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic61 _ _ _ _ _ Shared02.fact1386 («conditional_rule.product-coherent-transfers» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact60 : ¬(TopologyByExample.CoherentSpace (sp24)) :=
  propLogic15 _ _ _ fact59 («conditional_rule.sum-coherent» (X := (sp71)) (Y := (sp53)))
private theorem fact61 : ¬(CountablyCompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_countablyCompactSpace
private theorem fact62 : ¬(CompactSpace TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact61 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact63 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact64 : ¬(TopologicalSpace.NoetherianSpace (sp71)) :=
  propLogic24 _ _ fact63 («conditional_rule.one-point-compactification-noetherian-reflects» (X := (TopologyByExample.OpenLongRay)))
private theorem fact65 : ¬(TopologicalSpace.NoetherianSpace (sp24)) :=
  propLogic22 _ _ _ fact64 («conditional_rule.sum-noetherian» (X := (sp71)) (Y := (sp53)))
private theorem fact66 : ¬(ZeroDimensionalSpace (sp24)) :=
  propLogic22 _ _ _ fact46 («conditional_rule.sum-zero-dimensional» (X := (sp71)) (Y := (sp53)))
private theorem fact67 : ¬(Finite TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact62 (fun _ ↦ «conditional_rule.finite-implies-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact68 : ¬(Finite (sp71)) :=
  propLogic12 _ _ fact67 («conditional_rule.one-point-compactification-finite» (X := (TopologyByExample.OpenLongRay)))
private theorem fact69 : ¬(Finite (sp24)) :=
  propLogic22 _ _ _ fact68 («conditional_rule.sum-finite» (X := (sp71)) (Y := (sp53)))
private theorem fact70 : ¬(∀ S : Set (Set TopologyByExample.OpenLongRay), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := TopologyByExample.OpenLongRay.not_countableChainCondition
private theorem fact71 : ¬(TopologicalSpace.SeparableSpace TopologyByExample.OpenLongRay) :=
  propLogic3 _ _ fact70 (fun _ ↦ «conditional_rule.separable-implies-countable-chain-condition» (X := (TopologyByExample.OpenLongRay)))
private theorem fact72 : ¬(Countable TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact73 : ¬(Countable (sp71)) :=
  propLogic12 _ _ fact72 («conditional_rule.one-point-compactification-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact74 : ¬(Countable (sp24)) :=
  propLogic22 _ _ _ fact73 («conditional_rule.sum-countable» (X := (sp71)) (Y := (sp53)))
private theorem fact75 : TopologyByExample.CountablyParacompactSpace TopologyByExample.OpenLongRay := TopologyByExample.OpenLongRay.instCountablyParacompactSpace
private theorem fact76 : ¬(ParacompactSpace TopologyByExample.OpenLongRay) := TopologyByExample.OpenLongRay.not_paracompactSpace
private theorem fact77 : ¬(LindelofSpace TopologyByExample.OpenLongRay) :=
  propLogic76 _ _ _ fact75 fact76 (fun _ _ ↦ «conditional_rule.lindelof-countably-paracompact-implies-paracompact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact78 : ¬(FirstCountableTopology (sp71)) :=
  propLogic135 _ _ _ Shared01.fact1306 fact77 («conditional_rule.one-point-compactification-not-first-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact79 : ¬(FirstCountableTopology (sp24)) :=
  propLogic22 _ _ _ fact78 («conditional_rule.sum-first-countable» (X := (sp71)) (Y := (sp53)))
private theorem fact80 : ¬(SecondCountableTopology TopologyByExample.OpenLongRay) :=
  propLogic1 _ _ fact71 (fun _ ↦ «conditional_rule.second-countable-implies-separable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact81 : ¬(SecondCountableTopology (sp71)) :=
  propLogic24 _ _ fact80 («conditional_rule.one-point-compactification-second-countable» (X := (TopologyByExample.OpenLongRay)))
private theorem fact82 : ¬(SecondCountableTopology (sp24)) :=
  propLogic22 _ _ _ fact81 («conditional_rule.sum-second-countable» (X := (sp71)) (Y := (sp53)))
private theorem fact83 : ¬(BaireSpace (sp53)) :=
  have _h165 : Nonempty (sp72) := condition24
  have _h166 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic60 _ _ _ _ _ _ _ Shared03.fact838 («conditional_rule.product-baire-transfers» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact84 : ¬(BaireSpace (sp24)) :=
  propLogic15 _ _ _ fact83 («conditional_rule.sum-baire» (X := (sp71)) (Y := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition85 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := by
  have h172 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := inferInstance
  exact h172
private theorem fact86 : ¬(TopologyByExample.KCSpace (sp44)) :=
  have _h171 : Nonempty (sp72) := condition24
  have _h173 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic74 _ _ _ Shared03.fact16 («conditional_rule.product-kc-space-factors» (X := (sp72)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact87 : ¬(TopologyByExample.KCSpace (sp20)) :=
  propLogic81 _ _ _ fact86 («conditional_rule.sum-kc-space» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact88 : ¬(T2Space (sp44)) :=
  have _h178 : Nonempty (sp72) := condition24
  have _h179 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic15 _ _ _ Shared03.fact23 («conditional_rule.product-t2» (X := (sp72)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact89 : ¬(T2Space (sp20)) :=
  propLogic81 _ _ _ fact88 («conditional_rule.sum-t2» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact90 : LocallyCompactSpace (sp44) :=
  propLogic30 _ _ _ Shared02.fact1397 Shared03.fact9 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp72)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact91 : LocallyCompactSpace (sp20) :=
  propLogic82 _ _ _ Shared02.fact864 fact90 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact92 : ¬(ZeroDimensionalSpace (sp44)) :=
  have _h188 : Nonempty (sp72) := condition24
  have _h189 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic15 _ _ _ Shared03.fact25 («conditional_rule.product-zero-dimensional» (X := (sp72)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact93 : ¬(ZeroDimensionalSpace (sp20)) :=
  propLogic81 _ _ _ fact92 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact94 : ¬(BaireSpace (sp44)) :=
  have _h194 : Nonempty (sp72) := condition24
  have _h195 : Nonempty TopologyByExample.AlmostDisjointNoetherianNat := condition85
  propLogic100 _ _ _ _ _ _ _ Shared03.fact4 («conditional_rule.product-baire-transfers» (X := (sp72)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact95 : ¬(BaireSpace (sp20)) :=
  propLogic81 _ _ _ fact94 («conditional_rule.sum-baire» (X := (TopologyByExample.SpecRealSpace)) (Y := (sp44)))
private theorem fact96 : TopologyByExample.TDSpace (sp44) :=
  propLogic30 _ _ _ Shared01.fact1309 Shared03.fact21 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp72)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact97 : T1Space (sp44) :=
  propLogic30 _ _ _ Shared02.fact1407 Shared03.fact12 (fun _ _ ↦ «conditional_rule.product-t1.forward» (X := (sp72)) (Y := (TopologyByExample.AlmostDisjointNoetherianNat)))
private theorem fact98 : T2Space TopologyByExample.KirchSpace := inferInstance
private theorem fact99 : T1Space TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-t1» (X := (TopologyByExample.KirchSpace)))
private theorem fact100 : TopologyByExample.TDSpace TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (TopologyByExample.KirchSpace)))
private theorem fact101 : TopologyByExample.TDSpace (sp65) :=
  propLogic80 _ _ _ Shared01.fact28 fact100 («conditional_rule.sum-t-d» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact102 : T1Space (sp65) :=
  propLogic80 _ _ _ Shared01.fact27 fact99 («conditional_rule.sum-t1» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact103 : TopologyByExample.KCSpace TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-kc» (X := (TopologyByExample.KirchSpace)))
private theorem fact104 : TopologyByExample.KCSpace (sp65) :=
  propLogic80 _ _ _ Shared01.fact13 fact103 («conditional_rule.sum-kc-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact105 : T2Space (sp65) :=
  propLogic80 _ _ _ Shared01.fact12 fact98 («conditional_rule.sum-t2» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact106 : TopologyByExample.DSpace TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact107 : TopologyByExample.DSpace (sp65) :=
  propLogic80 _ _ _ Shared01.fact24 fact106 («conditional_rule.sum-d-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact108 : TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace :=
  propLogic6 _ _ fact103 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (TopologyByExample.KirchSpace)))
private theorem fact109 : TopologyByExample.WellFilteredSpace (sp65) :=
  propLogic80 _ _ _ Shared01.fact23 fact108 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact110 : TopologyByExample.SoberSpace TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact98 (fun _ ↦ «conditional_rule.t2-implies-sober» (X := (TopologyByExample.KirchSpace)))
private theorem fact111 : TopologyByExample.SoberSpace (sp65) :=
  propLogic80 _ _ _ Shared01.fact21 fact110 («conditional_rule.sum-sober» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact112 : ¬(AlexandrovDiscrete (sp65)) :=
  propLogic14 _ _ _ Shared01.fact2 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact113 : ¬(TopologyByExample.ScottTopologySpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact29 («conditional_rule.sum-scott» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact114 : ¬(TopologyByExample.BSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact6 («conditional_rule.sum-b-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact115 : ¬(TopologyByExample.CSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact5 («conditional_rule.sum-c-space» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact116 : ¬(TopologyByExample.CoreCompactSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact22 («conditional_rule.sum-core-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact117 : ¬(CompactSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact18 («conditional_rule.sum-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact118 : ¬(LocallyCompactSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact19 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact119 : ¬(PrespectralSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact20 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact120 : TopologyByExample.CoherentSpace TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact103 (fun _ ↦ «conditional_rule.kc-implies-coherent» (X := (TopologyByExample.KirchSpace)))
private theorem fact121 : TopologyByExample.CoherentSpace (sp65) :=
  propLogic80 _ _ _ Shared01.fact14 fact120 («conditional_rule.sum-coherent» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact122 : ¬(TopologicalSpace.NoetherianSpace (sp65)) :=
  propLogic14 _ _ _ Shared01.fact26 («conditional_rule.sum-noetherian» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact123 : ¬(TopologyByExample.SemiregularSpace TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_semiregularSpace
private theorem fact124 : ¬(RegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact123 (fun _ ↦ «conditional_rule.regular-implies-semiregular» (X := (TopologyByExample.KirchSpace)))
private theorem fact125 : ¬(CompletelyRegularSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact124 (fun _ ↦ «conditional_rule.completely-regular-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact126 : ¬(ZeroDimensionalSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact125 (fun _ ↦ «conditional_rule.zero-dimensional-implies-completely-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact127 : ¬(ZeroDimensionalSpace (sp65)) :=
  propLogic28 _ _ _ fact126 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact128 : ¬(Finite (sp65)) :=
  propLogic14 _ _ _ Shared01.fact25 («conditional_rule.sum-finite» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact129 : Countable TopologyByExample.KirchSpace := inferInstance
private theorem fact130 : Countable (sp65) :=
  propLogic80 _ _ _ Shared01.fact3 fact129 («conditional_rule.sum-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact131 : ¬(FirstCountableTopology (sp65)) :=
  propLogic14 _ _ _ Shared01.fact1 («conditional_rule.sum-first-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact132 : ¬(SecondCountableTopology (sp65)) :=
  propLogic14 _ _ _ Shared01.fact4 («conditional_rule.sum-second-countable» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact133 : ¬(TopologyByExample.HasIsolatedPoint TopologyByExample.KirchSpace) := TopologyByExample.KirchSpace.not_hasIsolatedPoint
private theorem fact134 : ¬(¬ IsMeagre (Set.univ : Set TopologyByExample.KirchSpace)) :=
  propLogic56 _ _ _ _ fact129 fact99 fact133 (fun _ _ h3 ↦ «conditional_rule.countable-t1-second-category-implies-isolated-point» (X := (TopologyByExample.KirchSpace)) (h3 := h3))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition135 : Nonempty TopologyByExample.KirchSpace := by
  have h270 : Nonempty TopologyByExample.KirchSpace := inferInstance
  exact h270
private theorem fact136 : ¬(BaireSpace TopologyByExample.KirchSpace) :=
  have _h271 : Nonempty TopologyByExample.KirchSpace := condition135
  propLogic1 _ _ fact134 (fun _ ↦ «conditional_rule.baire-nonempty-implies-second-category» (X := (TopologyByExample.KirchSpace)))
private theorem fact137 : ¬(BaireSpace (sp65)) :=
  propLogic28 _ _ _ fact136 («conditional_rule.sum-baire» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact138 : T0Space TopologyByExample.KirchSpace :=
  propLogic7 _ _ fact99 (fun _ ↦ «conditional_rule.t1-implies-t0» (X := (TopologyByExample.KirchSpace)))
private theorem fact139 : T0Space (sp65) :=
  propLogic80 _ _ _ Shared01.fact10 fact138 («conditional_rule.sum-t0» (X := (TopologyByExample.ArensSpace)) (Y := (TopologyByExample.KirchSpace)))
private theorem fact140 : TopologyByExample.TDSpace (sp39) :=
  propLogic82 _ _ _ Shared03.fact369 Shared03.fact789 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact141 : T1Space (sp39) :=
  propLogic82 _ _ _ Shared03.fact352 Shared03.fact792 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact142 : ¬(TopologyByExample.KCSpace (sp39)) :=
  propLogic81 _ _ _ Shared03.fact778 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact143 : ¬(T2Space (sp39)) :=
  propLogic81 _ _ _ Shared03.fact794 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact144 : TopologyByExample.DSpace (sp39) :=
  propLogic82 _ _ _ Shared03.fact378 Shared03.fact769 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact145 : ¬(TopologyByExample.WellFilteredSpace (sp39)) :=
  propLogic81 _ _ _ Shared03.fact795 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact146 : ¬(TopologyByExample.SoberSpace (sp39)) :=
  propLogic81 _ _ _ Shared03.fact787 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact147 : ¬(AlexandrovDiscrete (sp39)) :=
  propLogic90 _ _ _ Shared03.fact356 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact148 : ¬(TopologyByExample.ScottTopologySpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact382 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact149 : ¬(TopologyByExample.BSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact363 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact150 : ¬(TopologyByExample.CSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact370 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact151 : TopologyByExample.CoreCompactSpace (sp39) :=
  propLogic82 _ _ _ Shared03.fact374 Shared03.fact765 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact152 : ¬(CompactSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact372 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact153 : LocallyCompactSpace (sp39) :=
  propLogic82 _ _ _ Shared03.fact373 Shared03.fact779 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact154 : ¬(PrespectralSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact362 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact155 : ¬(TopologyByExample.CoherentSpace (sp39)) :=
  propLogic81 _ _ _ Shared03.fact756 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact156 : ¬(TopologicalSpace.NoetherianSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact381 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact157 : ¬(ZeroDimensionalSpace (sp39)) :=
  propLogic90 _ _ _ Shared03.fact361 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact158 : ¬(Finite (sp39)) :=
  propLogic90 _ _ _ Shared03.fact379 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact159 : ¬(Countable (sp39)) :=
  propLogic90 _ _ _ Shared03.fact377 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact160 : FirstCountableTopology (sp39) :=
  propLogic82 _ _ _ Shared03.fact380 Shared03.fact776 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact161 : ¬(SecondCountableTopology (sp39)) :=
  propLogic90 _ _ _ Shared03.fact383 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact162 : ¬(BaireSpace (sp39)) :=
  propLogic81 _ _ _ Shared03.fact754 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact163 : T0Space (sp39) :=
  propLogic82 _ _ _ Shared03.fact385 Shared03.fact791 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact164 : ¬(TopologyByExample.TDSpace (sp43)) :=
  propLogic81 _ _ _ Shared01.fact1476 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact165 : ¬(T1Space (sp43)) :=
  propLogic81 _ _ _ Shared00.fact718 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact166 : ¬(TopologyByExample.KCSpace (sp43)) :=
  propLogic81 _ _ _ Shared00.fact710 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact167 : ¬(T2Space (sp43)) :=
  propLogic81 _ _ _ Shared00.fact720 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact168 : TopologyByExample.DSpace (sp43) :=
  propLogic82 _ _ _ Shared03.fact378 Shared01.fact1452 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact169 : ¬(TopologyByExample.WellFilteredSpace (sp43)) :=
  propLogic81 _ _ _ Shared01.fact1482 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact170 : ¬(TopologyByExample.SoberSpace (sp43)) :=
  propLogic81 _ _ _ Shared01.fact1474 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact171 : ¬(AlexandrovDiscrete (sp43)) :=
  propLogic90 _ _ _ Shared03.fact356 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact172 : ¬(TopologyByExample.ScottTopologySpace (sp43)) :=
  propLogic90 _ _ _ Shared03.fact382 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact173 : ¬(TopologyByExample.BSpace (sp43)) :=
  propLogic90 _ _ _ Shared03.fact363 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact174 : ¬(TopologyByExample.CSpace (sp43)) :=
  propLogic90 _ _ _ Shared03.fact370 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact175 : TopologyByExample.CoreCompactSpace (sp43) :=
  propLogic82 _ _ _ Shared03.fact374 Shared01.fact1444 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact176 : ¬(CompactSpace (sp43)) :=
  propLogic90 _ _ _ Shared03.fact372 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact177 : LocallyCompactSpace (sp43) :=
  propLogic82 _ _ _ Shared03.fact373 Shared01.fact1463 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact178 : ¬(PrespectralSpace (sp43)) :=
  propLogic90 _ _ _ Shared03.fact362 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact179 : TopologyByExample.CoherentSpace (sp43) :=
  propLogic82 _ _ _ Shared03.fact371 Shared01.fact1434 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact180 : ¬(TopologicalSpace.NoetherianSpace (sp43)) :=
  propLogic90 _ _ _ Shared03.fact381 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact181 : ¬(ZeroDimensionalSpace (sp43)) :=
  propLogic90 _ _ _ Shared03.fact361 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact182 : ¬(Finite (sp43)) :=
  propLogic90 _ _ _ Shared03.fact379 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact183 : ¬(Countable (sp43)) :=
  propLogic90 _ _ _ Shared03.fact377 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact184 : FirstCountableTopology (sp43) :=
  propLogic82 _ _ _ Shared03.fact380 Shared01.fact1460 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact185 : ¬(SecondCountableTopology (sp43)) :=
  propLogic90 _ _ _ Shared03.fact383 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact186 : ¬(BaireSpace (sp43)) :=
  propLogic81 _ _ _ Shared00.fact690 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact187 : T0Space (sp43) :=
  propLogic82 _ _ _ Shared03.fact385 Shared01.fact1480 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact188 : TopologyByExample.TDSpace (sp49) :=
  propLogic80 _ _ _ Shared03.fact369 Shared02.fact588 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact189 : ¬(T1Space (sp49)) :=
  propLogic28 _ _ _ Shared02.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact190 : ¬(TopologyByExample.KCSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact581 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact191 : ¬(T2Space (sp49)) :=
  propLogic28 _ _ _ Shared02.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact192 : TopologyByExample.DSpace (sp49) :=
  propLogic80 _ _ _ Shared03.fact378 Shared02.fact573 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact193 : ¬(TopologyByExample.WellFilteredSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact593 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact194 : ¬(TopologyByExample.SoberSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact587 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact195 : ¬(AlexandrovDiscrete (sp49)) :=
  propLogic14 _ _ _ Shared03.fact356 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact196 : ¬(TopologyByExample.ScottTopologySpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact382 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact197 : ¬(TopologyByExample.BSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact363 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact198 : ¬(TopologyByExample.CSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact370 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact199 : TopologyByExample.CoreCompactSpace (sp49) :=
  propLogic80 _ _ _ Shared03.fact374 Shared02.fact571 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact200 : ¬(CompactSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact372 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact201 : LocallyCompactSpace (sp49) :=
  propLogic80 _ _ _ Shared03.fact373 Shared02.fact582 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact202 : ¬(PrespectralSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact362 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact203 : TopologyByExample.CoherentSpace (sp49) :=
  propLogic80 _ _ _ Shared03.fact371 Shared02.fact566 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact204 : ¬(TopologicalSpace.NoetherianSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact381 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact205 : ¬(ZeroDimensionalSpace (sp49)) :=
  propLogic14 _ _ _ Shared03.fact361 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact206 : ¬(Finite (sp49)) :=
  propLogic14 _ _ _ Shared03.fact379 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact207 : ¬(Countable (sp49)) :=
  propLogic14 _ _ _ Shared03.fact377 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact208 : FirstCountableTopology (sp49) :=
  propLogic80 _ _ _ Shared03.fact380 Shared02.fact580 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact209 : ¬(SecondCountableTopology (sp49)) :=
  propLogic14 _ _ _ Shared03.fact383 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact210 : ¬(BaireSpace (sp49)) :=
  propLogic28 _ _ _ Shared02.fact562 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact211 : T0Space (sp49) :=
  propLogic80 _ _ _ Shared03.fact385 Shared02.fact590 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact212 : TopologyByExample.TDSpace (sp70) :=
  propLogic19 _ _ _ Shared03.fact369 Shared03.fact788 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact213 : T1Space (sp70) :=
  propLogic19 _ _ _ Shared03.fact352 Shared03.fact750 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact214 : ¬(TopologyByExample.KCSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact215 : ¬(T2Space (sp70)) :=
  propLogic15 _ _ _ Shared03.fact829 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact216 : TopologyByExample.DSpace (sp70) :=
  propLogic19 _ _ _ Shared03.fact378 Shared03.fact768 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact217 : ¬(TopologyByExample.WellFilteredSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact785 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact218 : ¬(TopologyByExample.SoberSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact786 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact219 : ¬(AlexandrovDiscrete (sp70)) :=
  propLogic15 _ _ _ Shared03.fact800 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact220 : ¬(TopologyByExample.ScottTopologySpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact822 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact221 : ¬(TopologyByExample.BSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact804 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact222 : ¬(TopologyByExample.CSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact803 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact223 : TopologyByExample.CoreCompactSpace (sp70) :=
  propLogic19 _ _ _ Shared03.fact374 Shared03.fact764 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact224 : ¬(CompactSpace (sp70)) :=
  propLogic22 _ _ _ Shared03.fact372 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact225 : LocallyCompactSpace (sp70) :=
  propLogic19 _ _ _ Shared03.fact373 Shared03.fact763 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact226 : ¬(PrespectralSpace (sp70)) :=
  propLogic22 _ _ _ Shared03.fact362 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact227 : TopologyByExample.CoherentSpace (sp70) :=
  propLogic19 _ _ _ Shared03.fact371 Shared02.fact565 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact228 : ¬(TopologicalSpace.NoetherianSpace (sp70)) :=
  propLogic22 _ _ _ Shared03.fact381 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact229 : ¬(ZeroDimensionalSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact833 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact230 : ¬(Finite (sp70)) :=
  propLogic15 _ _ _ Shared03.fact815 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact231 : ¬(Countable (sp70)) :=
  propLogic22 _ _ _ Shared03.fact377 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact232 : FirstCountableTopology (sp70) :=
  propLogic19 _ _ _ Shared03.fact380 Shared03.fact773 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact233 : ¬(SecondCountableTopology (sp70)) :=
  propLogic22 _ _ _ Shared03.fact383 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact234 : ¬(BaireSpace (sp70)) :=
  propLogic15 _ _ _ Shared03.fact753 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact235 : T0Space (sp70) :=
  propLogic19 _ _ _ Shared03.fact385 Shared03.fact790 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (CofiniteTopology ℕ)))
private theorem fact236 : TopologyByExample.TDSpace (sp50) :=
  propLogic20 _ _ fact212 («conditional_rule.open-extension-t-d» (X := (sp70)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition237 : Nonempty TopologyByExample.LongRay := by
  have h474 : Nonempty TopologyByExample.LongRay := inferInstance
  exact h474
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition238 : Nonempty (sp70) := by
  have h475 : Nonempty TopologyByExample.LongRay := condition237
  let : Nonempty TopologyByExample.LongRay := h475
  have h473 : Nonempty (sp70) := inferInstance
  exact h473
private theorem fact239 : ¬(T1Space (sp50)) :=
  have _h476 : Nonempty (sp70) := condition238
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp70)))
private theorem fact240 : ¬(TopologyByExample.KCSpace (sp50)) :=
  have _h479 : Nonempty (sp70) := condition238
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp70)))
private theorem fact241 : ¬(T2Space (sp50)) :=
  have _h482 : Nonempty (sp70) := condition238
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp70)))
private theorem fact242 : TopologyByExample.DSpace (sp50) :=
  propLogic20 _ _ fact216 («conditional_rule.open-extension-d-space» (X := (sp70)))
private theorem fact243 : ¬(TopologyByExample.WellFilteredSpace (sp50)) :=
  propLogic17 _ _ fact217 («conditional_rule.open-extension-well-filtered» (X := (sp70)))
private theorem fact244 : ¬(TopologyByExample.SoberSpace (sp50)) :=
  propLogic17 _ _ fact218 («conditional_rule.open-extension-sober» (X := (sp70)))
private theorem fact245 : ¬(AlexandrovDiscrete (sp50)) :=
  propLogic17 _ _ fact219 («conditional_rule.open-extension-alexandrov» (X := (sp70)))
private theorem fact246 : ¬(TopologyByExample.ScottTopologySpace (sp50)) :=
  propLogic17 _ _ fact220 («conditional_rule.open-extension-scott» (X := (sp70)))
private theorem fact247 : ¬(TopologyByExample.BSpace (sp50)) :=
  propLogic17 _ _ fact221 («conditional_rule.open-extension-b-space» (X := (sp70)))
private theorem fact248 : ¬(TopologyByExample.CSpace (sp50)) :=
  propLogic17 _ _ fact222 («conditional_rule.open-extension-c-space» (X := (sp70)))
private theorem fact249 : TopologyByExample.CoreCompactSpace (sp50) :=
  propLogic20 _ _ fact223 («conditional_rule.open-extension-core-compact» (X := (sp70)))
private theorem fact250 : CompactSpace (sp50) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp70)))
private theorem fact251 : LocallyCompactSpace (sp50) :=
  propLogic20 _ _ fact225 («conditional_rule.open-extension-locally-compact» (X := (sp70)))
private theorem fact252 : ¬(PrespectralSpace (sp50)) :=
  propLogic17 _ _ fact226 («conditional_rule.open-extension-compact-open-basis» (X := (sp70)))
private theorem fact253 : TopologyByExample.CoherentSpace (sp50) :=
  propLogic20 _ _ fact227 («conditional_rule.open-extension-coherent» (X := (sp70)))
private theorem fact254 : ¬(TopologicalSpace.NoetherianSpace (sp50)) :=
  propLogic17 _ _ fact228 («conditional_rule.open-extension-noetherian» (X := (sp70)))
private theorem fact255 : ¬(ZeroDimensionalSpace (sp50)) :=
  have _h511 : Nonempty (sp70) := condition238
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact256 : ¬(Finite (sp50)) :=
  propLogic17 _ _ fact230 («conditional_rule.open-extension-finite» (X := (sp70)))
private theorem fact257 : ¬(Countable (sp50)) :=
  propLogic17 _ _ fact231 («conditional_rule.open-extension-countable» (X := (sp70)))
private theorem fact258 : FirstCountableTopology (sp50) :=
  propLogic20 _ _ fact232 («conditional_rule.open-extension-first-countable» (X := (sp70)))
private theorem fact259 : ¬(SecondCountableTopology (sp50)) :=
  propLogic17 _ _ fact233 («conditional_rule.open-extension-second-countable» (X := (sp70)))
private theorem fact260 : ¬(BaireSpace (sp50)) :=
  propLogic17 _ _ fact234 («conditional_rule.open-extension-baire» (X := (sp70)))
private theorem fact261 : T0Space (sp50) :=
  propLogic20 _ _ fact235 («conditional_rule.open-extension-t0» (X := (sp70)))
private theorem fact262 : ¬(AlexandrovDiscrete (sp53)) :=
  have _h526 : Nonempty (sp72) := condition24
  have _h527 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic14 _ _ _ Shared00.fact332 («conditional_rule.product-alexandrov» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact263 : ¬(TopologyByExample.ScottTopologySpace (sp53)) :=
  have _h530 : Nonempty (sp72) := condition24
  have _h531 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic31 _ _ _ _ _ Shared00.fact352 («conditional_rule.product-scott-transfers» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact264 : ¬(TopologyByExample.BSpace (sp53)) :=
  have _h534 : Nonempty (sp72) := condition24
  have _h535 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.product-b-space» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact265 : ¬(TopologyByExample.CSpace (sp53)) :=
  have _h538 : Nonempty (sp72) := condition24
  have _h539 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic14 _ _ _ Shared00.fact337 («conditional_rule.product-c-space» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact266 : ¬(PrespectralSpace (sp53)) :=
  have _h542 : Nonempty (sp72) := condition24
  have _h543 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic14 _ _ _ Shared02.fact1394 («conditional_rule.product-compact-open-basis» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact267 : ¬(TopologicalSpace.NoetherianSpace (sp53)) :=
  have _h546 : Nonempty (sp72) := condition24
  have _h547 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic14 _ _ _ Shared02.fact1415 («conditional_rule.product-noetherian» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact268 : ¬(ZeroDimensionalSpace (sp53)) :=
  have _h550 : Nonempty (sp72) := condition24
  have _h551 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic14 _ _ _ Shared00.fact357 («conditional_rule.product-zero-dimensional» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact269 : ¬(Finite (sp53)) :=
  have _h554 : Nonempty (sp72) := condition24
  have _h555 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.product-finite» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact270 : ¬(Countable (sp53)) :=
  have _h558 : Nonempty (sp72) := condition24
  have _h559 : Nonempty TopologyByExample.NatUpperSpace := condition25
  propLogic14 _ _ _ Shared02.fact1404 («conditional_rule.product-countable» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact271 : FirstCountableTopology (sp72) :=
  (by
    let I := Bool
    exact (TopologyByExample.LineWithOrigins.firstCountableTopology))
private theorem fact272 : FirstCountableTopology (sp53) :=
  propLogic18 _ _ _ fact271 Shared03.fact1072 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact273 : SecondCountableTopology (sp72) :=
  have h566 : Finite Bool := inferInstance
  let : Finite Bool := h566
  have h567 : Countable Bool := (by
    let I := Bool
    let h_finite := h566
    exact (inferInstance))
  let : Countable Bool := h567
  (by
    let I := Bool
    let h_finite := h566
    let h_countable := h567
    exact (TopologyByExample.LineWithOrigins.secondCountableTopology))
private theorem fact274 : SecondCountableTopology (sp53) :=
  propLogic18 _ _ _ fact273 Shared03.fact1081 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp72)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact275 : ¬(TopologyByExample.TDSpace (sp32)) :=
  propLogic81 _ _ _ Shared01.fact1476 («conditional_rule.sum-t-d» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact276 : ¬(T1Space (sp32)) :=
  propLogic81 _ _ _ Shared00.fact718 («conditional_rule.sum-t1» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact277 : ¬(TopologyByExample.KCSpace (sp32)) :=
  propLogic90 _ _ _ Shared00.fact351 («conditional_rule.sum-kc-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact278 : ¬(T2Space (sp32)) :=
  propLogic90 _ _ _ Shared00.fact355 («conditional_rule.sum-t2» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact279 : TopologyByExample.DSpace (sp32) :=
  propLogic82 _ _ _ Shared02.fact1408 Shared01.fact1452 («conditional_rule.sum-d-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact280 : ¬(TopologyByExample.WellFilteredSpace (sp32)) :=
  propLogic81 _ _ _ Shared01.fact1482 («conditional_rule.sum-well-filtered» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact281 : ¬(TopologyByExample.SoberSpace (sp32)) :=
  propLogic81 _ _ _ Shared01.fact1474 («conditional_rule.sum-sober» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact282 : ¬(AlexandrovDiscrete (sp32)) :=
  propLogic90 _ _ _ Shared00.fact332 («conditional_rule.sum-alexandrov» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact283 : ¬(TopologyByExample.ScottTopologySpace (sp32)) :=
  propLogic90 _ _ _ Shared00.fact352 («conditional_rule.sum-scott» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact284 : ¬(TopologyByExample.BSpace (sp32)) :=
  propLogic90 _ _ _ Shared00.fact331 («conditional_rule.sum-b-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact285 : ¬(TopologyByExample.CSpace (sp32)) :=
  propLogic90 _ _ _ Shared00.fact337 («conditional_rule.sum-c-space» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact286 : TopologyByExample.CoreCompactSpace (sp32) :=
  propLogic82 _ _ _ Shared02.fact1398 Shared01.fact1444 («conditional_rule.sum-core-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact287 : ¬(CompactSpace (sp32)) :=
  propLogic90 _ _ _ Shared02.fact1391 («conditional_rule.sum-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact288 : LocallyCompactSpace (sp32) :=
  propLogic82 _ _ _ Shared02.fact1397 Shared01.fact1463 («conditional_rule.sum-locally-compact» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact289 : ¬(PrespectralSpace (sp32)) :=
  propLogic90 _ _ _ Shared02.fact1394 («conditional_rule.sum-compact-open-basis» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact290 : ¬(TopologyByExample.CoherentSpace (sp32)) :=
  propLogic90 _ _ _ Shared02.fact1386 («conditional_rule.sum-coherent» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact291 : ¬(TopologicalSpace.NoetherianSpace (sp32)) :=
  propLogic90 _ _ _ Shared02.fact1415 («conditional_rule.sum-noetherian» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact292 : ¬(ZeroDimensionalSpace (sp32)) :=
  propLogic90 _ _ _ Shared00.fact357 («conditional_rule.sum-zero-dimensional» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact293 : ¬(Finite (sp32)) :=
  propLogic90 _ _ _ Shared00.fact350 («conditional_rule.sum-finite» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact294 : ¬(Countable (sp32)) :=
  propLogic90 _ _ _ Shared02.fact1404 («conditional_rule.sum-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact295 : FirstCountableTopology (sp32) :=
  propLogic82 _ _ _ fact271 Shared01.fact1460 («conditional_rule.sum-first-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact296 : SecondCountableTopology (sp32) :=
  propLogic82 _ _ _ fact273 Shared01.fact1472 («conditional_rule.sum-second-countable» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact297 : ¬(BaireSpace (sp32)) :=
  propLogic81 _ _ _ Shared00.fact690 («conditional_rule.sum-baire» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact298 : T0Space (sp32) :=
  propLogic82 _ _ _ Shared02.fact1425 Shared01.fact1480 («conditional_rule.sum-t0» (X := (sp72)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact299 : ¬(TopologyByExample.TDSpace (sp6)) :=
  propLogic90 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact300 : ¬(T1Space (sp6)) :=
  propLogic90 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact301 : ¬(TopologyByExample.KCSpace (sp6)) :=
  propLogic90 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact302 : ¬(T2Space (sp6)) :=
  propLogic90 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact303 : ¬(TopologyByExample.DSpace (sp27)) :=
  propLogic81 _ _ _ Shared00.fact566 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact304 : ¬(TopologyByExample.DSpace (sp6)) :=
  propLogic81 _ _ _ fact303 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact305 : ¬(TopologyByExample.WellFilteredSpace (sp27)) :=
  propLogic81 _ _ _ Shared00.fact587 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact306 : ¬(TopologyByExample.WellFilteredSpace (sp6)) :=
  propLogic81 _ _ _ fact305 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact307 : ¬(TopologyByExample.SoberSpace (sp27)) :=
  propLogic81 _ _ _ Shared00.fact579 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact308 : ¬(TopologyByExample.SoberSpace (sp6)) :=
  propLogic81 _ _ _ fact307 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact309 : ¬(AlexandrovDiscrete (sp6)) :=
  propLogic90 _ _ _ Shared03.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact310 : ¬(TopologyByExample.ScottTopologySpace (sp27)) :=
  propLogic81 _ _ _ Shared00.fact574 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact311 : ¬(TopologyByExample.ScottTopologySpace (sp6)) :=
  propLogic81 _ _ _ fact310 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact312 : ¬(TopologyByExample.BSpace (sp27)) :=
  propLogic81 _ _ _ Shared00.fact552 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact313 : ¬(TopologyByExample.BSpace (sp6)) :=
  propLogic81 _ _ _ fact312 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact314 : ¬(TopologyByExample.CSpace (sp27)) :=
  propLogic81 _ _ _ Shared00.fact555 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact315 : ¬(TopologyByExample.CSpace (sp6)) :=
  propLogic81 _ _ _ fact314 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact316 : TopologyByExample.CoreCompactSpace (sp27) :=
  propLogic82 _ _ _ Shared03.fact327 Shared00.fact564 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact317 : TopologyByExample.CoreCompactSpace (sp6) :=
  propLogic82 _ _ _ Shared03.fact702 fact316 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact318 : ¬(CompactSpace (sp27)) :=
  propLogic90 _ _ _ Shared03.fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact319 : ¬(CompactSpace (sp6)) :=
  propLogic81 _ _ _ fact318 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact320 : LocallyCompactSpace (sp27) :=
  propLogic82 _ _ _ Shared03.fact326 Shared00.fact572 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact321 : LocallyCompactSpace (sp6) :=
  propLogic82 _ _ _ Shared03.fact683 fact320 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact322 : PrespectralSpace (sp27) :=
  propLogic82 _ _ _ Shared03.fact324 Shared00.fact561 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact323 : PrespectralSpace (sp6) :=
  propLogic82 _ _ _ Shared03.fact698 fact322 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact324 : ¬(TopologyByExample.CoherentSpace (sp27)) :=
  propLogic81 _ _ _ Shared00.fact556 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact325 : ¬(TopologyByExample.CoherentSpace (sp6)) :=
  propLogic81 _ _ _ fact324 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact326 : ¬(TopologicalSpace.NoetherianSpace (sp27)) :=
  propLogic90 _ _ _ Shared03.fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact327 : ¬(TopologicalSpace.NoetherianSpace (sp6)) :=
  propLogic81 _ _ _ fact326 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact328 : ¬(ZeroDimensionalSpace (sp6)) :=
  propLogic90 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact329 : ¬(Finite (sp6)) :=
  propLogic90 _ _ _ Shared03.fact990 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact330 : ¬(Countable (sp27)) :=
  propLogic81 _ _ _ Shared00.fact565 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact331 : ¬(Countable (sp6)) :=
  propLogic81 _ _ _ fact330 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact332 : FirstCountableTopology (sp27) :=
  propLogic82 _ _ _ Shared03.fact331 Shared00.fact569 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact333 : FirstCountableTopology (sp6) :=
  propLogic82 _ _ _ Shared03.fact715 fact332 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact334 : SecondCountableTopology (sp27) :=
  propLogic82 _ _ _ Shared03.fact341 Shared00.fact576 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact335 : SecondCountableTopology (sp6) :=
  propLogic82 _ _ _ Shared03.fact714 fact334 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact336 : ¬(BaireSpace (sp27)) :=
  propLogic81 _ _ _ Shared00.fact554 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact337 : ¬(BaireSpace (sp6)) :=
  propLogic81 _ _ _ fact336 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact338 : T0Space (sp27) :=
  propLogic82 _ _ _ Shared03.fact342 Shared00.fact582 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact339 : T0Space (sp6) :=
  propLogic82 _ _ _ Shared03.fact671 fact338 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp27)))
private theorem fact340 : TopologyByExample.TDSpace (sp27) :=
  propLogic82 _ _ _ Shared03.fact345 Shared00.fact581 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact341 : ¬(T1Space (sp27)) :=
  propLogic90 _ _ _ Shared03.fact347 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact342 : ¬(TopologyByExample.KCSpace (sp27)) :=
  propLogic90 _ _ _ Shared03.fact335 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact343 : ¬(T2Space (sp27)) :=
  propLogic90 _ _ _ Shared03.fact348 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact344 : ¬(AlexandrovDiscrete (sp27)) :=
  propLogic81 _ _ _ Shared00.fact551 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact345 : ¬(ZeroDimensionalSpace (sp27)) :=
  propLogic90 _ _ _ Shared03.fact334 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact346 : ¬(Finite (sp27)) :=
  propLogic90 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))
private theorem fact347 : ¬(TopologyByExample.TDSpace (sp9)) :=
  propLogic14 _ _ _ Shared01.fact1476 («conditional_rule.sum-t-d» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact348 : ¬(T1Space (sp9)) :=
  propLogic14 _ _ _ Shared00.fact718 («conditional_rule.sum-t1» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact349 : ¬(TopologyByExample.KCSpace (sp9)) :=
  propLogic14 _ _ _ Shared00.fact710 («conditional_rule.sum-kc-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact350 : ¬(T2Space (sp9)) :=
  propLogic14 _ _ _ Shared00.fact720 («conditional_rule.sum-t2» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact351 : TopologyByExample.DSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact329 Shared03.fact165 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact352 : TopologyByExample.DSpace (sp9) :=
  propLogic80 _ _ _ Shared01.fact1452 fact351 («conditional_rule.sum-d-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact353 : ¬(TopologyByExample.WellFilteredSpace (sp9)) :=
  propLogic14 _ _ _ Shared01.fact1482 («conditional_rule.sum-well-filtered» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact354 : ¬(TopologyByExample.SoberSpace (sp9)) :=
  propLogic14 _ _ _ Shared01.fact1474 («conditional_rule.sum-sober» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact355 : ¬(AlexandrovDiscrete (sp9)) :=
  propLogic14 _ _ _ Shared00.fact686 («conditional_rule.sum-alexandrov» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact356 : ¬(TopologyByExample.ScottTopologySpace (sp9)) :=
  propLogic14 _ _ _ Shared00.fact713 («conditional_rule.sum-scott» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact357 : ¬(TopologyByExample.BSpace (sp9)) :=
  propLogic14 _ _ _ Shared00.fact689 («conditional_rule.sum-b-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact358 : ¬(TopologyByExample.CSpace (sp9)) :=
  propLogic14 _ _ _ Shared00.fact691 («conditional_rule.sum-c-space» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact359 : TopologyByExample.CoreCompactSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact327 Shared03.fact151 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact360 : TopologyByExample.CoreCompactSpace (sp9) :=
  propLogic80 _ _ _ Shared01.fact1444 fact359 («conditional_rule.sum-core-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition361 : Nonempty TopologyByExample.KhalimskyLine := by
  have h743 : Nonempty TopologyByExample.KhalimskyLine := inferInstance
  exact h743
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition362 : Nonempty TopologyByExample.CantorTwoOriginsSpace := by
  have h745 : Nonempty TopologyByExample.CantorTwoOriginsSpace := inferInstance
  exact h745
private theorem fact363 : ¬(CompactSpace (sp52)) :=
  have _h744 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h746 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic22 _ _ _ Shared03.fact323 («conditional_rule.product-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact364 : ¬(CompactSpace (sp9)) :=
  propLogic28 _ _ _ fact363 («conditional_rule.sum-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact365 : LocallyCompactSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact326 Shared03.fact150 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact366 : LocallyCompactSpace (sp9) :=
  propLogic80 _ _ _ Shared01.fact1463 fact365 («conditional_rule.sum-locally-compact» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact367 : PrespectralSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact324 Shared03.fact149 (fun _ _ ↦ «conditional_rule.product-compact-open-basis.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact368 : PrespectralSpace (sp9) :=
  propLogic80 _ _ _ Shared00.fact698 fact367 («conditional_rule.sum-compact-open-basis» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact369 : ¬(TopologyByExample.CoherentSpace (sp52)) :=
  have _h759 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h760 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic68 _ _ _ _ _ Shared03.fact129 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact370 : ¬(TopologyByExample.CoherentSpace (sp9)) :=
  propLogic28 _ _ _ fact369 («conditional_rule.sum-coherent» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact371 : ¬(TopologicalSpace.NoetherianSpace (sp52)) :=
  have _h765 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h766 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact780 («conditional_rule.product-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact372 : ¬(TopologicalSpace.NoetherianSpace (sp9)) :=
  propLogic28 _ _ _ fact371 («conditional_rule.sum-noetherian» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact373 : ¬(ZeroDimensionalSpace (sp9)) :=
  propLogic14 _ _ _ Shared00.fact724 («conditional_rule.sum-zero-dimensional» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact374 : ¬(Finite (sp9)) :=
  propLogic14 _ _ _ Shared00.fact707 («conditional_rule.sum-finite» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact375 : ¬(Countable (sp52)) :=
  have _h775 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h776 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact766 («conditional_rule.product-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact376 : ¬(Countable (sp9)) :=
  propLogic28 _ _ _ fact375 («conditional_rule.sum-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact377 : FirstCountableTopology (sp52) :=
  propLogic30 _ _ _ Shared03.fact331 Shared03.fact775 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact378 : FirstCountableTopology (sp9) :=
  propLogic80 _ _ _ Shared01.fact1460 fact377 («conditional_rule.sum-first-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact379 : SecondCountableTopology (sp52) :=
  propLogic30 _ _ _ Shared03.fact341 Shared03.fact774 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact380 : SecondCountableTopology (sp9) :=
  propLogic80 _ _ _ Shared01.fact1472 fact379 («conditional_rule.sum-second-countable» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact381 : ¬(BaireSpace (sp9)) :=
  propLogic14 _ _ _ Shared00.fact690 («conditional_rule.sum-baire» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact382 : T0Space (sp52) :=
  propLogic30 _ _ _ Shared03.fact342 Shared03.fact206 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact383 : T0Space (sp9) :=
  propLogic80 _ _ _ Shared01.fact1480 fact382 («conditional_rule.sum-t0» (X := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) (Y := (sp52)))
private theorem fact384 : TopologyByExample.TDSpace (sp35) :=
  propLogic82 _ _ _ Shared03.fact345 Shared03.fact789 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact385 : ¬(T1Space (sp35)) :=
  propLogic90 _ _ _ Shared03.fact347 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact386 : ¬(TopologyByExample.KCSpace (sp35)) :=
  propLogic90 _ _ _ Shared03.fact335 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact387 : ¬(T2Space (sp35)) :=
  propLogic90 _ _ _ Shared03.fact348 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact388 : TopologyByExample.DSpace (sp35) :=
  propLogic82 _ _ _ Shared03.fact329 Shared03.fact769 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact389 : ¬(TopologyByExample.WellFilteredSpace (sp35)) :=
  propLogic81 _ _ _ Shared03.fact795 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact390 : ¬(TopologyByExample.SoberSpace (sp35)) :=
  propLogic81 _ _ _ Shared03.fact787 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact391 : ¬(AlexandrovDiscrete (sp35)) :=
  propLogic81 _ _ _ Shared03.fact745 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact392 : ¬(TopologyByExample.ScottTopologySpace (sp35)) :=
  propLogic81 _ _ _ Shared03.fact783 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact393 : ¬(TopologyByExample.BSpace (sp35)) :=
  propLogic81 _ _ _ Shared03.fact748 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact394 : ¬(TopologyByExample.CSpace (sp35)) :=
  propLogic81 _ _ _ Shared03.fact755 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact395 : TopologyByExample.CoreCompactSpace (sp35) :=
  propLogic82 _ _ _ Shared03.fact327 Shared03.fact765 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact396 : ¬(CompactSpace (sp35)) :=
  propLogic90 _ _ _ Shared03.fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact397 : LocallyCompactSpace (sp35) :=
  propLogic82 _ _ _ Shared03.fact326 Shared03.fact779 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact398 : PrespectralSpace (sp35) :=
  propLogic82 _ _ _ Shared03.fact324 Shared03.fact762 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact399 : ¬(TopologyByExample.CoherentSpace (sp35)) :=
  propLogic81 _ _ _ Shared03.fact756 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact400 : ¬(TopologicalSpace.NoetherianSpace (sp35)) :=
  propLogic90 _ _ _ Shared03.fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact401 : ¬(ZeroDimensionalSpace (sp35)) :=
  propLogic90 _ _ _ Shared03.fact334 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact402 : ¬(Finite (sp35)) :=
  propLogic90 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact403 : ¬(Countable (sp35)) :=
  propLogic81 _ _ _ Shared03.fact767 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact404 : FirstCountableTopology (sp35) :=
  propLogic82 _ _ _ Shared03.fact331 Shared03.fact776 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact405 : SecondCountableTopology (sp35) :=
  propLogic82 _ _ _ Shared03.fact341 Shared03.fact784 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact406 : ¬(BaireSpace (sp35)) :=
  propLogic81 _ _ _ Shared03.fact754 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact407 : T0Space (sp35) :=
  propLogic82 _ _ _ Shared03.fact342 Shared03.fact791 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact408 : TopologyByExample.TDSpace (sp63) :=
  propLogic80 _ _ _ Shared03.fact309 Shared03.fact865 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact409 : ¬(T1Space (sp63)) :=
  propLogic28 _ _ _ Shared03.fact868 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact410 : ¬(TopologyByExample.KCSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact1074 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact411 : ¬(T2Space (sp63)) :=
  propLogic28 _ _ _ Shared03.fact1090 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact412 : ¬(TopologyByExample.DSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact854 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact413 : ¬(TopologyByExample.WellFilteredSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact1083 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact414 : ¬(TopologyByExample.SoberSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact1084 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact415 : ¬(AlexandrovDiscrete (sp63)) :=
  propLogic14 _ _ _ Shared03.fact282 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact416 : ¬(TopologyByExample.ScottTopologySpace (sp63)) :=
  propLogic14 _ _ _ Shared03.fact310 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact417 : ¬(TopologyByExample.BSpace (sp63)) :=
  propLogic14 _ _ _ Shared03.fact288 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact418 : ¬(TopologyByExample.CSpace (sp63)) :=
  propLogic14 _ _ _ Shared03.fact287 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact419 : ¬(TopologyByExample.CoreCompactSpace (sp63)) :=
  propLogic14 _ _ _ Shared03.fact299 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact420 : ¬(CompactSpace (sp63)) :=
  propLogic14 _ _ _ Shared03.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact421 : ¬(LocallyCompactSpace (sp63)) :=
  propLogic14 _ _ _ Shared03.fact286 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact422 : ¬(PrespectralSpace (sp63)) :=
  propLogic14 _ _ _ Shared03.fact295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact423 : TopologyByExample.CoherentSpace (sp63) :=
  propLogic80 _ _ _ Shared03.fact291 Shared03.fact1346 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact424 : ¬(TopologicalSpace.NoetherianSpace (sp63)) :=
  propLogic14 _ _ _ Shared03.fact308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact425 : ¬(ZeroDimensionalSpace (sp63)) :=
  propLogic14 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact426 : ¬(Finite (sp63)) :=
  propLogic14 _ _ _ Shared03.fact305 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact427 : ¬(Countable (sp63)) :=
  propLogic14 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact428 : FirstCountableTopology (sp63) :=
  propLogic80 _ _ _ Shared03.fact307 Shared03.fact1072 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact429 : SecondCountableTopology (sp63) :=
  propLogic80 _ _ _ Shared03.fact306 Shared03.fact1081 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact430 : ¬(BaireSpace (sp63)) :=
  propLogic28 _ _ _ Shared03.fact838 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact431 : T0Space (sp63) :=
  propLogic80 _ _ _ Shared03.fact311 Shared03.fact864 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact432 : ¬(TopologyByExample.TDSpace (sp41)) :=
  propLogic81 _ _ _ Shared01.fact1476 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact433 : ¬(T1Space (sp41)) :=
  propLogic81 _ _ _ Shared00.fact718 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact434 : ¬(TopologyByExample.KCSpace (sp41)) :=
  propLogic81 _ _ _ Shared00.fact710 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact435 : ¬(T2Space (sp41)) :=
  propLogic81 _ _ _ Shared00.fact720 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact436 : TopologyByExample.DSpace (sp41) :=
  propLogic82 _ _ _ Shared03.fact303 Shared01.fact1452 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact437 : ¬(TopologyByExample.WellFilteredSpace (sp41)) :=
  propLogic81 _ _ _ Shared01.fact1482 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact438 : ¬(TopologyByExample.SoberSpace (sp41)) :=
  propLogic81 _ _ _ Shared01.fact1474 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact439 : ¬(AlexandrovDiscrete (sp41)) :=
  propLogic90 _ _ _ Shared03.fact282 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact440 : ¬(TopologyByExample.ScottTopologySpace (sp41)) :=
  propLogic90 _ _ _ Shared03.fact310 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact441 : ¬(TopologyByExample.BSpace (sp41)) :=
  propLogic90 _ _ _ Shared03.fact288 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact442 : ¬(TopologyByExample.CSpace (sp41)) :=
  propLogic90 _ _ _ Shared03.fact287 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact443 : ¬(TopologyByExample.CoreCompactSpace (sp41)) :=
  propLogic90 _ _ _ Shared03.fact299 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact444 : ¬(CompactSpace (sp41)) :=
  propLogic90 _ _ _ Shared03.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact445 : ¬(LocallyCompactSpace (sp41)) :=
  propLogic90 _ _ _ Shared03.fact286 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact446 : ¬(PrespectralSpace (sp41)) :=
  propLogic90 _ _ _ Shared03.fact295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact447 : TopologyByExample.CoherentSpace (sp41) :=
  propLogic82 _ _ _ Shared03.fact291 Shared01.fact1434 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact448 : ¬(TopologicalSpace.NoetherianSpace (sp41)) :=
  propLogic90 _ _ _ Shared03.fact308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact449 : ¬(ZeroDimensionalSpace (sp41)) :=
  propLogic90 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact450 : ¬(Finite (sp41)) :=
  propLogic90 _ _ _ Shared03.fact305 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact451 : ¬(Countable (sp41)) :=
  propLogic90 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact452 : FirstCountableTopology (sp41) :=
  propLogic82 _ _ _ Shared03.fact307 Shared01.fact1460 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact453 : SecondCountableTopology (sp41) :=
  propLogic82 _ _ _ Shared03.fact306 Shared01.fact1472 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact454 : ¬(BaireSpace (sp41)) :=
  propLogic81 _ _ _ Shared00.fact690 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact455 : T0Space (sp41) :=
  propLogic82 _ _ _ Shared03.fact311 Shared01.fact1480 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact456 : TopologyByExample.TDSpace (sp47) :=
  propLogic80 _ _ _ Shared03.fact309 Shared02.fact588 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact457 : ¬(T1Space (sp47)) :=
  propLogic28 _ _ _ Shared02.fact591 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact458 : ¬(TopologyByExample.KCSpace (sp47)) :=
  propLogic28 _ _ _ Shared02.fact581 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact459 : ¬(T2Space (sp47)) :=
  propLogic28 _ _ _ Shared02.fact592 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact460 : TopologyByExample.DSpace (sp47) :=
  propLogic80 _ _ _ Shared03.fact303 Shared02.fact573 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact461 : ¬(TopologyByExample.WellFilteredSpace (sp47)) :=
  propLogic28 _ _ _ Shared02.fact593 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact462 : ¬(TopologyByExample.SoberSpace (sp47)) :=
  propLogic28 _ _ _ Shared02.fact587 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact463 : ¬(AlexandrovDiscrete (sp47)) :=
  propLogic14 _ _ _ Shared03.fact282 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact464 : ¬(TopologyByExample.ScottTopologySpace (sp47)) :=
  propLogic14 _ _ _ Shared03.fact310 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact465 : ¬(TopologyByExample.BSpace (sp47)) :=
  propLogic14 _ _ _ Shared03.fact288 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact466 : ¬(TopologyByExample.CSpace (sp47)) :=
  propLogic14 _ _ _ Shared03.fact287 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact467 : ¬(TopologyByExample.CoreCompactSpace (sp47)) :=
  propLogic14 _ _ _ Shared03.fact299 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact468 : ¬(CompactSpace (sp47)) :=
  propLogic14 _ _ _ Shared03.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact469 : ¬(LocallyCompactSpace (sp47)) :=
  propLogic14 _ _ _ Shared03.fact286 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact470 : ¬(PrespectralSpace (sp47)) :=
  propLogic14 _ _ _ Shared03.fact295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact471 : TopologyByExample.CoherentSpace (sp47) :=
  propLogic80 _ _ _ Shared03.fact291 Shared02.fact566 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact472 : ¬(TopologicalSpace.NoetherianSpace (sp47)) :=
  propLogic14 _ _ _ Shared03.fact308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact473 : ¬(ZeroDimensionalSpace (sp47)) :=
  propLogic14 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact474 : ¬(Finite (sp47)) :=
  propLogic14 _ _ _ Shared03.fact305 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact475 : ¬(Countable (sp47)) :=
  propLogic14 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact476 : FirstCountableTopology (sp47) :=
  propLogic80 _ _ _ Shared03.fact307 Shared02.fact580 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact477 : SecondCountableTopology (sp47) :=
  propLogic80 _ _ _ Shared03.fact306 Shared02.fact586 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact478 : ¬(BaireSpace (sp47)) :=
  propLogic28 _ _ _ Shared02.fact562 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact479 : T0Space (sp47) :=
  propLogic80 _ _ _ Shared03.fact311 Shared02.fact590 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))
private theorem fact480 : T1Space (sp69) :=
  propLogic19 _ _ _ Shared03.fact300 Shared03.fact750 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact481 : ¬(TopologyByExample.KCSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact482 : ¬(T2Space (sp69)) :=
  propLogic15 _ _ _ Shared03.fact829 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact483 : ¬(ZeroDimensionalSpace (sp69)) :=
  propLogic15 _ _ _ Shared03.fact833 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (CofiniteTopology ℕ)))
private theorem fact484 : TopologyByExample.TDSpace (sp37) :=
  propLogic20 _ _ fact408 («conditional_rule.open-extension-t-d» (X := (sp63)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition485 : Nonempty (sp63) := by
  have h997 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h997
  have h996 : Nonempty (sp63) := inferInstance
  exact h996
private theorem fact486 : ¬(T1Space (sp37)) :=
  have _h998 : Nonempty (sp63) := condition485
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp63)))
private theorem fact487 : ¬(TopologyByExample.KCSpace (sp37)) :=
  have _h1001 : Nonempty (sp63) := condition485
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp63)))
private theorem fact488 : ¬(T2Space (sp37)) :=
  have _h1004 : Nonempty (sp63) := condition485
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp63)))
private theorem fact489 : ¬(TopologyByExample.DSpace (sp37)) :=
  propLogic17 _ _ fact412 («conditional_rule.open-extension-d-space» (X := (sp63)))
private theorem fact490 : ¬(TopologyByExample.WellFilteredSpace (sp37)) :=
  propLogic17 _ _ fact413 («conditional_rule.open-extension-well-filtered» (X := (sp63)))
private theorem fact491 : ¬(TopologyByExample.SoberSpace (sp37)) :=
  propLogic17 _ _ fact414 («conditional_rule.open-extension-sober» (X := (sp63)))
private theorem fact492 : ¬(AlexandrovDiscrete (sp37)) :=
  propLogic17 _ _ fact415 («conditional_rule.open-extension-alexandrov» (X := (sp63)))
private theorem fact493 : ¬(TopologyByExample.ScottTopologySpace (sp37)) :=
  propLogic17 _ _ fact416 («conditional_rule.open-extension-scott» (X := (sp63)))
private theorem fact494 : ¬(TopologyByExample.BSpace (sp37)) :=
  propLogic17 _ _ fact417 («conditional_rule.open-extension-b-space» (X := (sp63)))
private theorem fact495 : ¬(TopologyByExample.CSpace (sp37)) :=
  propLogic17 _ _ fact418 («conditional_rule.open-extension-c-space» (X := (sp63)))
private theorem fact496 : ¬(TopologyByExample.CoreCompactSpace (sp37)) :=
  propLogic17 _ _ fact419 («conditional_rule.open-extension-core-compact» (X := (sp63)))
private theorem fact497 : CompactSpace (sp37) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp63)))
private theorem fact498 : ¬(LocallyCompactSpace (sp37)) :=
  propLogic17 _ _ fact421 («conditional_rule.open-extension-locally-compact» (X := (sp63)))
private theorem fact499 : ¬(PrespectralSpace (sp37)) :=
  propLogic17 _ _ fact422 («conditional_rule.open-extension-compact-open-basis» (X := (sp63)))
private theorem fact500 : TopologyByExample.CoherentSpace (sp37) :=
  propLogic20 _ _ fact423 («conditional_rule.open-extension-coherent» (X := (sp63)))
private theorem fact501 : ¬(TopologicalSpace.NoetherianSpace (sp37)) :=
  propLogic17 _ _ fact424 («conditional_rule.open-extension-noetherian» (X := (sp63)))
private theorem fact502 : ¬(ZeroDimensionalSpace (sp37)) :=
  have _h1033 : Nonempty (sp63) := condition485
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp63)))
private theorem fact503 : ¬(Finite (sp37)) :=
  propLogic17 _ _ fact426 («conditional_rule.open-extension-finite» (X := (sp63)))
private theorem fact504 : ¬(Countable (sp37)) :=
  propLogic17 _ _ fact427 («conditional_rule.open-extension-countable» (X := (sp63)))
private theorem fact505 : FirstCountableTopology (sp37) :=
  propLogic20 _ _ fact428 («conditional_rule.open-extension-first-countable» (X := (sp63)))
private theorem fact506 : SecondCountableTopology (sp37) :=
  propLogic20 _ _ fact429 («conditional_rule.open-extension-second-countable» (X := (sp63)))
private theorem fact507 : ¬(BaireSpace (sp37)) :=
  propLogic17 _ _ fact430 («conditional_rule.open-extension-baire» (X := (sp63)))
private theorem fact508 : T0Space (sp37) :=
  propLogic20 _ _ fact431 («conditional_rule.open-extension-t0» (X := (sp63)))
private theorem fact509 : ¬(TopologyByExample.TDSpace (sp22)) :=
  propLogic17 _ _ fact432 («conditional_rule.open-extension-t-d» (X := (sp41)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition510 : Nonempty (CofiniteTopology ℕ) := by
  have h1053 : Infinite ℕ := inferInstance
  let : Infinite ℕ := h1053
  have h1052 : Nonempty (CofiniteTopology ℕ) := (by
    let X := ℕ
    let h_infinite := h1053
    exact (inferInstance))
  exact h1052
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition511 : Nonempty TopologyByExample.NatTopScottSpace := by
  have h1055 : Nonempty TopologyByExample.NatTopScottSpace := inferInstance
  exact h1055
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition512 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := by
  have h1054 : Nonempty (CofiniteTopology ℕ) := condition510
  let : Nonempty (CofiniteTopology ℕ) := h1054
  have h1056 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  let : Nonempty TopologyByExample.NatTopScottSpace := h1056
  have h1051 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h1051
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition513 : Nonempty (sp41) := by
  have h1057 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition512
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h1057
  have h1050 : Nonempty (sp41) := inferInstance
  exact h1050
private theorem fact514 : ¬(T1Space (sp22)) :=
  have _h1058 : Nonempty (sp41) := condition513
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp41)))
private theorem fact515 : ¬(TopologyByExample.KCSpace (sp22)) :=
  have _h1061 : Nonempty (sp41) := condition513
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp41)))
private theorem fact516 : ¬(T2Space (sp22)) :=
  have _h1064 : Nonempty (sp41) := condition513
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp41)))
private theorem fact517 : TopologyByExample.DSpace (sp22) :=
  propLogic20 _ _ fact436 («conditional_rule.open-extension-d-space» (X := (sp41)))
private theorem fact518 : ¬(TopologyByExample.WellFilteredSpace (sp22)) :=
  propLogic17 _ _ fact437 («conditional_rule.open-extension-well-filtered» (X := (sp41)))
private theorem fact519 : ¬(TopologyByExample.SoberSpace (sp22)) :=
  propLogic17 _ _ fact438 («conditional_rule.open-extension-sober» (X := (sp41)))
private theorem fact520 : ¬(AlexandrovDiscrete (sp22)) :=
  propLogic17 _ _ fact439 («conditional_rule.open-extension-alexandrov» (X := (sp41)))
private theorem fact521 : ¬(TopologyByExample.ScottTopologySpace (sp22)) :=
  propLogic17 _ _ fact440 («conditional_rule.open-extension-scott» (X := (sp41)))
private theorem fact522 : ¬(TopologyByExample.BSpace (sp22)) :=
  propLogic17 _ _ fact441 («conditional_rule.open-extension-b-space» (X := (sp41)))
private theorem fact523 : ¬(TopologyByExample.CSpace (sp22)) :=
  propLogic17 _ _ fact442 («conditional_rule.open-extension-c-space» (X := (sp41)))
private theorem fact524 : ¬(TopologyByExample.CoreCompactSpace (sp22)) :=
  propLogic17 _ _ fact443 («conditional_rule.open-extension-core-compact» (X := (sp41)))
private theorem fact525 : CompactSpace (sp22) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp41)))
private theorem fact526 : ¬(LocallyCompactSpace (sp22)) :=
  propLogic17 _ _ fact445 («conditional_rule.open-extension-locally-compact» (X := (sp41)))
private theorem fact527 : ¬(PrespectralSpace (sp22)) :=
  propLogic17 _ _ fact446 («conditional_rule.open-extension-compact-open-basis» (X := (sp41)))
private theorem fact528 : TopologyByExample.CoherentSpace (sp22) :=
  propLogic20 _ _ fact447 («conditional_rule.open-extension-coherent» (X := (sp41)))
private theorem fact529 : ¬(TopologicalSpace.NoetherianSpace (sp22)) :=
  propLogic17 _ _ fact448 («conditional_rule.open-extension-noetherian» (X := (sp41)))
private theorem fact530 : ¬(ZeroDimensionalSpace (sp22)) :=
  have _h1093 : Nonempty (sp41) := condition513
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact531 : ¬(Finite (sp22)) :=
  propLogic17 _ _ fact450 («conditional_rule.open-extension-finite» (X := (sp41)))
private theorem fact532 : ¬(Countable (sp22)) :=
  propLogic17 _ _ fact451 («conditional_rule.open-extension-countable» (X := (sp41)))
private theorem fact533 : FirstCountableTopology (sp22) :=
  propLogic20 _ _ fact452 («conditional_rule.open-extension-first-countable» (X := (sp41)))
private theorem fact534 : SecondCountableTopology (sp22) :=
  propLogic20 _ _ fact453 («conditional_rule.open-extension-second-countable» (X := (sp41)))
private theorem fact535 : ¬(BaireSpace (sp22)) :=
  propLogic17 _ _ fact454 («conditional_rule.open-extension-baire» (X := (sp41)))
private theorem fact536 : T0Space (sp22) :=
  propLogic20 _ _ fact455 («conditional_rule.open-extension-t0» (X := (sp41)))
private theorem fact537 : PreconnectedSpace TopologyByExample.KirchSpace := inferInstance
private theorem fact538 : ¬(Subsingleton TopologyByExample.KirchSpace) :=
  have _h1110 : Nonempty TopologyByExample.KirchSpace := condition135
  propLogic3 _ _ fact133 (fun _ ↦ «conditional_rule.nonempty-subsingleton-implies-has-isolated-point» (X := (TopologyByExample.KirchSpace)))
private theorem fact539 : ¬(DiscreteTopology TopologyByExample.KirchSpace) :=
  propLogic76 _ _ _ fact537 fact538 (fun _ _ ↦ «conditional_rule.discrete-connected-implies-subsingleton» (X := (TopologyByExample.KirchSpace)))
private theorem fact540 : ¬(AlexandrovDiscrete TopologyByExample.KirchSpace) :=
  propLogic23 _ _ _ fact99 fact539 (fun _ _ ↦ «conditional_rule.alexandrov-t1-implies-discrete» (X := (TopologyByExample.KirchSpace)))
private theorem fact541 : FirstCountableTopology TopologyByExample.KirchSpace := inferInstance
private theorem fact542 : ¬(WeaklyLocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic27 _ _ _ fact98 fact124 (fun _ _ ↦ «conditional_rule.t2-weakly-locally-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact543 : ¬(LocallyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact542 (fun _ ↦ «conditional_rule.locally-compact-implies-weakly-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact544 : ¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace) :=
  propLogic44 _ _ _ _ fact129 fact541 fact543 (fun _ _ _ ↦ «conditional_rule.countable-first-countable-scott-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact545 : ¬(TopologyByExample.CSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.c-space-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact546 : ¬(TopologyByExample.BSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact545 (fun _ ↦ «conditional_rule.b-space-implies-c-space» (X := (TopologyByExample.KirchSpace)))
private theorem fact547 : ¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace) :=
  propLogic34 _ _ _ fact110 fact543 (fun _ _ ↦ «conditional_rule.sober-core-compact-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact548 : ¬(CountablyCompactSpace TopologyByExample.KirchSpace) :=
  propLogic138 _ _ _ _ fact541 fact98 fact124 (fun _ _ _ ↦ «conditional_rule.first-countable-t2-countably-compact-implies-regular» (X := (TopologyByExample.KirchSpace)))
private theorem fact549 : ¬(CompactSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact548 (fun _ ↦ «conditional_rule.compact-implies-countably-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact550 : ¬(PrespectralSpace TopologyByExample.KirchSpace) :=
  propLogic1 _ _ fact543 (fun _ ↦ «conditional_rule.compact-open-basis-implies-locally-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact551 : ¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace) :=
  propLogic3 _ _ fact549 (fun _ ↦ «conditional_rule.noetherian-implies-compact» (X := (TopologyByExample.KirchSpace)))
private theorem fact552 : ¬(TopologyByExample.ScatteredSpace TopologyByExample.KirchSpace) :=
  propLogic118 _ _ _ fact133 fact538 (fun _ h2 ↦ «conditional_rule.scattered-no-isolated-point-implies-subsingleton» (X := (TopologyByExample.KirchSpace)) (h2 := h2))
private theorem fact553 : ¬(Finite TopologyByExample.KirchSpace) :=
  propLogic23 _ _ _ fact138 fact552 (fun _ _ ↦ «conditional_rule.finite-t0-implies-scattered» (X := (TopologyByExample.KirchSpace)))
private theorem fact554 : SecondCountableTopology TopologyByExample.KirchSpace :=
  propLogic45 _ _ _ fact129 fact541 (fun _ _ ↦ «conditional_rule.countable-first-countable-implies-second-countable» (X := (TopologyByExample.KirchSpace)))
private theorem fact555 : ¬(TopologyByExample.TDSpace (sp14)) :=
  propLogic90 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact556 : ¬(T1Space (sp14)) :=
  propLogic90 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact557 : ¬(TopologyByExample.KCSpace (sp14)) :=
  propLogic90 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact558 : ¬(T2Space (sp14)) :=
  propLogic90 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact559 : ¬(TopologyByExample.DSpace (sp40)) :=
  propLogic81 _ _ _ Shared02.fact904 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact560 : ¬(TopologyByExample.DSpace (sp14)) :=
  propLogic81 _ _ _ fact559 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact561 : ¬(TopologyByExample.WellFilteredSpace (sp40)) :=
  propLogic81 _ _ _ Shared02.fact912 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact562 : ¬(TopologyByExample.WellFilteredSpace (sp14)) :=
  propLogic81 _ _ _ fact561 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact563 : ¬(TopologyByExample.SoberSpace (sp40)) :=
  propLogic81 _ _ _ Shared02.fact909 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact564 : ¬(TopologyByExample.SoberSpace (sp14)) :=
  propLogic81 _ _ _ fact563 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact565 : ¬(AlexandrovDiscrete (sp14)) :=
  propLogic90 _ _ _ Shared03.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact566 : ¬(TopologyByExample.ScottTopologySpace (sp40)) :=
  propLogic81 _ _ _ Shared02.fact907 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact567 : ¬(TopologyByExample.ScottTopologySpace (sp14)) :=
  propLogic81 _ _ _ fact566 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact568 : ¬(TopologyByExample.BSpace (sp40)) :=
  propLogic81 _ _ _ Shared02.fact894 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact569 : ¬(TopologyByExample.BSpace (sp14)) :=
  propLogic81 _ _ _ fact568 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact570 : ¬(TopologyByExample.CSpace (sp40)) :=
  propLogic81 _ _ _ Shared02.fact896 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact571 : ¬(TopologyByExample.CSpace (sp14)) :=
  propLogic81 _ _ _ fact570 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact572 : TopologyByExample.CoreCompactSpace (sp40) :=
  propLogic82 _ _ _ Shared03.fact327 Shared02.fact902 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact573 : TopologyByExample.CoreCompactSpace (sp14) :=
  propLogic82 _ _ _ Shared03.fact702 fact572 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact574 : ¬(CompactSpace (sp40)) :=
  propLogic90 _ _ _ Shared03.fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact575 : ¬(CompactSpace (sp14)) :=
  propLogic81 _ _ _ fact574 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact576 : LocallyCompactSpace (sp40) :=
  propLogic82 _ _ _ Shared03.fact326 Shared02.fact906 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact577 : LocallyCompactSpace (sp14) :=
  propLogic82 _ _ _ Shared03.fact683 fact576 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact578 : PrespectralSpace (sp40) :=
  propLogic82 _ _ _ Shared03.fact324 Shared02.fact901 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact579 : PrespectralSpace (sp14) :=
  propLogic82 _ _ _ Shared03.fact698 fact578 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact580 : TopologyByExample.CoherentSpace (sp40) :=
  propLogic82 _ _ _ Shared03.fact320 Shared02.fact898 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact581 : TopologyByExample.CoherentSpace (sp14) :=
  propLogic82 _ _ _ Shared01.fact285 fact580 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact582 : ¬(TopologicalSpace.NoetherianSpace (sp40)) :=
  propLogic90 _ _ _ Shared03.fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact583 : ¬(TopologicalSpace.NoetherianSpace (sp14)) :=
  propLogic81 _ _ _ fact582 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact584 : ¬(ZeroDimensionalSpace (sp14)) :=
  propLogic90 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact585 : ¬(Finite (sp14)) :=
  propLogic90 _ _ _ Shared03.fact990 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact586 : Countable (sp40) :=
  propLogic82 _ _ _ Shared03.fact328 Shared02.fact903 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact587 : Countable (sp14) :=
  propLogic82 _ _ _ Shared03.fact713 fact586 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact588 : FirstCountableTopology (sp40) :=
  propLogic82 _ _ _ Shared03.fact331 Shared02.fact905 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact589 : FirstCountableTopology (sp14) :=
  propLogic82 _ _ _ Shared03.fact715 fact588 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact590 : SecondCountableTopology (sp40) :=
  propLogic82 _ _ _ Shared03.fact341 Shared02.fact908 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact591 : SecondCountableTopology (sp14) :=
  propLogic82 _ _ _ Shared03.fact714 fact590 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact592 : ¬(BaireSpace (sp40)) :=
  propLogic81 _ _ _ Shared02.fact895 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact593 : ¬(BaireSpace (sp14)) :=
  propLogic81 _ _ _ fact592 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact594 : T0Space (sp40) :=
  propLogic82 _ _ _ Shared03.fact342 Shared02.fact911 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact595 : T0Space (sp14) :=
  propLogic82 _ _ _ Shared03.fact671 fact594 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp40)))
private theorem fact596 : TopologyByExample.TDSpace (sp40) :=
  propLogic82 _ _ _ Shared03.fact345 Shared02.fact910 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact597 : ¬(T1Space (sp40)) :=
  propLogic90 _ _ _ Shared03.fact347 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact598 : ¬(TopologyByExample.KCSpace (sp40)) :=
  propLogic90 _ _ _ Shared03.fact335 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact599 : ¬(T2Space (sp40)) :=
  propLogic90 _ _ _ Shared03.fact348 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact600 : ¬(AlexandrovDiscrete (sp40)) :=
  propLogic81 _ _ _ Shared02.fact893 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact601 : ¬(ZeroDimensionalSpace (sp40)) :=
  propLogic90 _ _ _ Shared03.fact334 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact602 : ¬(Finite (sp40)) :=
  propLogic90 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))
private theorem fact603 : ¬(TopologyByExample.TDSpace (sp38)) :=
  propLogic81 _ _ _ Shared01.fact1476 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact604 : ¬(T1Space (sp38)) :=
  propLogic90 _ _ _ Shared03.fact347 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact605 : ¬(TopologyByExample.KCSpace (sp38)) :=
  propLogic90 _ _ _ Shared03.fact335 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact606 : ¬(T2Space (sp38)) :=
  propLogic90 _ _ _ Shared03.fact348 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact607 : TopologyByExample.DSpace (sp38) :=
  propLogic82 _ _ _ Shared03.fact329 Shared01.fact1452 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact608 : ¬(TopologyByExample.WellFilteredSpace (sp38)) :=
  propLogic81 _ _ _ Shared01.fact1482 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact609 : ¬(TopologyByExample.SoberSpace (sp38)) :=
  propLogic81 _ _ _ Shared01.fact1474 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact610 : ¬(AlexandrovDiscrete (sp38)) :=
  propLogic81 _ _ _ Shared00.fact686 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact611 : ¬(TopologyByExample.ScottTopologySpace (sp38)) :=
  propLogic81 _ _ _ Shared00.fact713 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact612 : ¬(TopologyByExample.BSpace (sp38)) :=
  propLogic81 _ _ _ Shared00.fact689 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact613 : ¬(TopologyByExample.CSpace (sp38)) :=
  propLogic81 _ _ _ Shared00.fact691 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact614 : TopologyByExample.CoreCompactSpace (sp38) :=
  propLogic82 _ _ _ Shared03.fact327 Shared01.fact1444 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact615 : ¬(CompactSpace (sp38)) :=
  propLogic90 _ _ _ Shared03.fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact616 : LocallyCompactSpace (sp38) :=
  propLogic82 _ _ _ Shared03.fact326 Shared01.fact1463 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact617 : PrespectralSpace (sp38) :=
  propLogic82 _ _ _ Shared03.fact324 Shared00.fact698 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact618 : TopologyByExample.CoherentSpace (sp38) :=
  propLogic82 _ _ _ Shared03.fact320 Shared01.fact1434 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact619 : ¬(TopologicalSpace.NoetherianSpace (sp38)) :=
  propLogic90 _ _ _ Shared03.fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact620 : ¬(ZeroDimensionalSpace (sp38)) :=
  propLogic90 _ _ _ Shared03.fact334 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact621 : ¬(Finite (sp38)) :=
  propLogic90 _ _ _ Shared03.fact330 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact622 : Countable (sp38) :=
  propLogic82 _ _ _ Shared03.fact328 Shared00.fact702 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact623 : FirstCountableTopology (sp38) :=
  propLogic82 _ _ _ Shared03.fact331 Shared01.fact1460 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact624 : SecondCountableTopology (sp38) :=
  propLogic82 _ _ _ Shared03.fact341 Shared01.fact1472 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact625 : ¬(BaireSpace (sp38)) :=
  propLogic81 _ _ _ Shared00.fact690 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact626 : T0Space (sp38) :=
  propLogic82 _ _ _ Shared03.fact342 Shared01.fact1480 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))
private theorem fact627 : TopologyByExample.TDSpace (sp68) :=
  propLogic19 _ _ _ Shared03.fact345 Shared03.fact788 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact628 : ¬(T1Space (sp68)) :=
  propLogic22 _ _ _ Shared03.fact347 («conditional_rule.sum-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact629 : ¬(TopologyByExample.KCSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact818 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact630 : ¬(T2Space (sp68)) :=
  propLogic15 _ _ _ Shared03.fact829 («conditional_rule.sum-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact631 : TopologyByExample.DSpace (sp68) :=
  propLogic19 _ _ _ Shared03.fact329 Shared03.fact768 («conditional_rule.sum-d-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact632 : ¬(TopologyByExample.WellFilteredSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact785 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact633 : ¬(TopologyByExample.SoberSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact786 («conditional_rule.sum-sober» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact634 : ¬(AlexandrovDiscrete (sp68)) :=
  propLogic15 _ _ _ Shared03.fact800 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact635 : ¬(TopologyByExample.ScottTopologySpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact822 («conditional_rule.sum-scott» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact636 : ¬(TopologyByExample.BSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact804 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact637 : ¬(TopologyByExample.CSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact803 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact638 : TopologyByExample.CoreCompactSpace (sp68) :=
  propLogic19 _ _ _ Shared03.fact327 Shared03.fact764 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact639 : ¬(CompactSpace (sp68)) :=
  propLogic22 _ _ _ Shared03.fact323 («conditional_rule.sum-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact640 : LocallyCompactSpace (sp68) :=
  propLogic19 _ _ _ Shared03.fact326 Shared03.fact763 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact641 : PrespectralSpace (sp68) :=
  propLogic19 _ _ _ Shared03.fact324 Shared03.fact761 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact642 : TopologyByExample.CoherentSpace (sp68) :=
  propLogic19 _ _ _ Shared03.fact320 Shared02.fact565 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact643 : ¬(TopologicalSpace.NoetherianSpace (sp68)) :=
  propLogic22 _ _ _ Shared03.fact336 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact644 : ¬(ZeroDimensionalSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact833 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact645 : ¬(Finite (sp68)) :=
  propLogic15 _ _ _ Shared03.fact815 («conditional_rule.sum-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact646 : Countable (sp68) :=
  propLogic19 _ _ _ Shared03.fact328 Shared03.fact749 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact647 : FirstCountableTopology (sp68) :=
  propLogic19 _ _ _ Shared03.fact331 Shared03.fact773 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact648 : SecondCountableTopology (sp68) :=
  propLogic19 _ _ _ Shared03.fact341 Shared03.fact772 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact649 : ¬(BaireSpace (sp68)) :=
  propLogic15 _ _ _ Shared03.fact753 («conditional_rule.sum-baire» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact650 : T0Space (sp68) :=
  propLogic19 _ _ _ Shared03.fact342 Shared03.fact790 («conditional_rule.sum-t0» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact651 : ¬(TopologyByExample.TDSpace (sp29)) :=
  propLogic90 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact652 : ¬(T1Space (sp29)) :=
  propLogic90 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact653 : ¬(TopologyByExample.KCSpace (sp29)) :=
  propLogic90 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact654 : ¬(T2Space (sp29)) :=
  propLogic90 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact655 : ¬(TopologyByExample.DSpace (sp29)) :=
  propLogic81 _ _ _ Shared00.fact1202 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact656 : ¬(TopologyByExample.WellFilteredSpace (sp29)) :=
  propLogic81 _ _ _ Shared00.fact1238 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact657 : ¬(TopologyByExample.SoberSpace (sp29)) :=
  propLogic81 _ _ _ Shared00.fact1224 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact658 : ¬(AlexandrovDiscrete (sp29)) :=
  propLogic90 _ _ _ Shared03.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact659 : TopologyByExample.ScottTopologySpace (sp29) :=
  propLogic82 _ _ _ Shared01.fact1340 Shared00.fact1220 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact660 : TopologyByExample.BSpace (sp60) :=
  propLogic80 _ _ _ Shared03.fact315 Shared03.fact1286 («conditional_rule.sum-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact661 : TopologyByExample.BSpace (sp29) :=
  propLogic82 _ _ _ Shared03.fact679 fact660 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact662 : TopologyByExample.CSpace (sp60) :=
  propLogic80 _ _ _ Shared03.fact319 Shared03.fact1291 («conditional_rule.sum-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact663 : TopologyByExample.CSpace (sp29) :=
  propLogic82 _ _ _ Shared03.fact682 fact662 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact664 : TopologyByExample.CoreCompactSpace (sp29) :=
  propLogic82 _ _ _ Shared03.fact702 Shared00.fact1201 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact665 : ¬(CompactSpace (sp29)) :=
  propLogic81 _ _ _ Shared00.fact1194 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact666 : LocallyCompactSpace (sp29) :=
  propLogic82 _ _ _ Shared03.fact683 Shared00.fact1213 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact667 : PrespectralSpace (sp29) :=
  propLogic82 _ _ _ Shared03.fact698 Shared00.fact1198 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact668 : TopologyByExample.CoherentSpace (sp60) :=
  propLogic80 _ _ _ Shared03.fact320 Shared03.fact1346 («conditional_rule.sum-coherent» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact669 : TopologyByExample.CoherentSpace (sp29) :=
  propLogic82 _ _ _ Shared01.fact285 fact668 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact670 : ¬(TopologicalSpace.NoetherianSpace (sp29)) :=
  propLogic81 _ _ _ Shared00.fact1215 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact671 : ¬(ZeroDimensionalSpace (sp29)) :=
  propLogic90 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact672 : ¬(Finite (sp29)) :=
  propLogic90 _ _ _ Shared03.fact990 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact673 : Countable (sp60) :=
  propLogic80 _ _ _ Shared03.fact328 Shared03.fact1066 («conditional_rule.sum-countable» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact674 : Countable (sp29) :=
  propLogic82 _ _ _ Shared03.fact713 fact673 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact675 : FirstCountableTopology (sp29) :=
  propLogic82 _ _ _ Shared03.fact715 Shared00.fact1206 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact676 : SecondCountableTopology (sp29) :=
  propLogic82 _ _ _ Shared03.fact714 Shared00.fact1223 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact677 : ¬(BaireSpace (sp29)) :=
  propLogic81 _ _ _ Shared00.fact1190 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact678 : T0Space (sp29) :=
  propLogic82 _ _ _ Shared03.fact671 Shared00.fact1227 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp60)))
private theorem fact679 : TopologyByExample.TDSpace (sp60) :=
  propLogic80 _ _ _ Shared03.fact345 Shared03.fact865 («conditional_rule.sum-t-d» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact680 : AlexandrovDiscrete (sp60) :=
  propLogic80 _ _ _ Shared03.fact314 Shared03.fact849 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.NatUpperSpace)))
private theorem fact681 : ¬(TopologyByExample.TDSpace (sp17)) :=
  propLogic17 _ _ fact603 («conditional_rule.open-extension-t-d» (X := (sp38)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition682 : Nonempty (sp38) := by
  have h1396 : Nonempty TopologyByExample.KhalimskyLine := condition361
  let : Nonempty TopologyByExample.KhalimskyLine := h1396
  have h1395 : Nonempty (sp38) := inferInstance
  exact h1395
private theorem fact683 : ¬(T1Space (sp17)) :=
  have _h1397 : Nonempty (sp38) := condition682
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp38)))
private theorem fact684 : ¬(TopologyByExample.KCSpace (sp17)) :=
  have _h1400 : Nonempty (sp38) := condition682
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp38)))
private theorem fact685 : ¬(T2Space (sp17)) :=
  have _h1403 : Nonempty (sp38) := condition682
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp38)))
private theorem fact686 : TopologyByExample.DSpace (sp17) :=
  propLogic20 _ _ fact607 («conditional_rule.open-extension-d-space» (X := (sp38)))
private theorem fact687 : ¬(TopologyByExample.WellFilteredSpace (sp17)) :=
  propLogic17 _ _ fact608 («conditional_rule.open-extension-well-filtered» (X := (sp38)))
private theorem fact688 : ¬(TopologyByExample.SoberSpace (sp17)) :=
  propLogic17 _ _ fact609 («conditional_rule.open-extension-sober» (X := (sp38)))
private theorem fact689 : ¬(AlexandrovDiscrete (sp17)) :=
  propLogic17 _ _ fact610 («conditional_rule.open-extension-alexandrov» (X := (sp38)))
private theorem fact690 : ¬(TopologyByExample.ScottTopologySpace (sp17)) :=
  propLogic17 _ _ fact611 («conditional_rule.open-extension-scott» (X := (sp38)))
private theorem fact691 : ¬(TopologyByExample.BSpace (sp17)) :=
  propLogic17 _ _ fact612 («conditional_rule.open-extension-b-space» (X := (sp38)))
private theorem fact692 : ¬(TopologyByExample.CSpace (sp17)) :=
  propLogic17 _ _ fact613 («conditional_rule.open-extension-c-space» (X := (sp38)))
private theorem fact693 : TopologyByExample.CoreCompactSpace (sp17) :=
  propLogic20 _ _ fact614 («conditional_rule.open-extension-core-compact» (X := (sp38)))
private theorem fact694 : CompactSpace (sp17) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp38)))
private theorem fact695 : LocallyCompactSpace (sp17) :=
  propLogic20 _ _ fact616 («conditional_rule.open-extension-locally-compact» (X := (sp38)))
private theorem fact696 : PrespectralSpace (sp17) :=
  propLogic20 _ _ fact617 («conditional_rule.open-extension-compact-open-basis» (X := (sp38)))
private theorem fact697 : TopologyByExample.CoherentSpace (sp17) :=
  propLogic20 _ _ fact618 («conditional_rule.open-extension-coherent» (X := (sp38)))
private theorem fact698 : ¬(TopologicalSpace.NoetherianSpace (sp17)) :=
  propLogic17 _ _ fact619 («conditional_rule.open-extension-noetherian» (X := (sp38)))
private theorem fact699 : ¬(ZeroDimensionalSpace (sp17)) :=
  have _h1432 : Nonempty (sp38) := condition682
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact700 : ¬(Finite (sp17)) :=
  propLogic17 _ _ fact621 («conditional_rule.open-extension-finite» (X := (sp38)))
private theorem fact701 : Countable (sp17) :=
  propLogic20 _ _ fact622 («conditional_rule.open-extension-countable» (X := (sp38)))
private theorem fact702 : FirstCountableTopology (sp17) :=
  propLogic20 _ _ fact623 («conditional_rule.open-extension-first-countable» (X := (sp38)))
private theorem fact703 : SecondCountableTopology (sp17) :=
  propLogic20 _ _ fact624 («conditional_rule.open-extension-second-countable» (X := (sp38)))
private theorem fact704 : ¬(BaireSpace (sp17)) :=
  propLogic17 _ _ fact625 («conditional_rule.open-extension-baire» (X := (sp38)))
private theorem fact705 : T0Space (sp17) :=
  propLogic20 _ _ fact626 («conditional_rule.open-extension-t0» (X := (sp38)))
private theorem fact706 : TopologyByExample.TDSpace (sp45) :=
  propLogic20 _ _ fact627 («conditional_rule.open-extension-t-d» (X := (sp68)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition707 : Nonempty (sp68) := by
  have h1450 : Nonempty TopologyByExample.KhalimskyLine := condition361
  let : Nonempty TopologyByExample.KhalimskyLine := h1450
  have h1449 : Nonempty (sp68) := inferInstance
  exact h1449
private theorem fact708 : ¬(T1Space (sp45)) :=
  have _h1451 : Nonempty (sp68) := condition707
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp68)))
private theorem fact709 : ¬(TopologyByExample.KCSpace (sp45)) :=
  have _h1454 : Nonempty (sp68) := condition707
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp68)))
private theorem fact710 : ¬(T2Space (sp45)) :=
  have _h1457 : Nonempty (sp68) := condition707
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp68)))
private theorem fact711 : TopologyByExample.DSpace (sp45) :=
  propLogic20 _ _ fact631 («conditional_rule.open-extension-d-space» (X := (sp68)))
private theorem fact712 : ¬(TopologyByExample.WellFilteredSpace (sp45)) :=
  propLogic17 _ _ fact632 («conditional_rule.open-extension-well-filtered» (X := (sp68)))
private theorem fact713 : ¬(TopologyByExample.SoberSpace (sp45)) :=
  propLogic17 _ _ fact633 («conditional_rule.open-extension-sober» (X := (sp68)))
private theorem fact714 : ¬(AlexandrovDiscrete (sp45)) :=
  propLogic17 _ _ fact634 («conditional_rule.open-extension-alexandrov» (X := (sp68)))
private theorem fact715 : ¬(TopologyByExample.ScottTopologySpace (sp45)) :=
  propLogic17 _ _ fact635 («conditional_rule.open-extension-scott» (X := (sp68)))
private theorem fact716 : ¬(TopologyByExample.BSpace (sp45)) :=
  propLogic17 _ _ fact636 («conditional_rule.open-extension-b-space» (X := (sp68)))
private theorem fact717 : ¬(TopologyByExample.CSpace (sp45)) :=
  propLogic17 _ _ fact637 («conditional_rule.open-extension-c-space» (X := (sp68)))
private theorem fact718 : TopologyByExample.CoreCompactSpace (sp45) :=
  propLogic20 _ _ fact638 («conditional_rule.open-extension-core-compact» (X := (sp68)))
private theorem fact719 : CompactSpace (sp45) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp68)))
private theorem fact720 : LocallyCompactSpace (sp45) :=
  propLogic20 _ _ fact640 («conditional_rule.open-extension-locally-compact» (X := (sp68)))
private theorem fact721 : PrespectralSpace (sp45) :=
  propLogic20 _ _ fact641 («conditional_rule.open-extension-compact-open-basis» (X := (sp68)))
private theorem fact722 : TopologyByExample.CoherentSpace (sp45) :=
  propLogic20 _ _ fact642 («conditional_rule.open-extension-coherent» (X := (sp68)))
private theorem fact723 : ¬(TopologicalSpace.NoetherianSpace (sp45)) :=
  propLogic17 _ _ fact643 («conditional_rule.open-extension-noetherian» (X := (sp68)))
private theorem fact724 : ¬(ZeroDimensionalSpace (sp45)) :=
  have _h1486 : Nonempty (sp68) := condition707
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact725 : ¬(Finite (sp45)) :=
  propLogic17 _ _ fact645 («conditional_rule.open-extension-finite» (X := (sp68)))
private theorem fact726 : Countable (sp45) :=
  propLogic20 _ _ fact646 («conditional_rule.open-extension-countable» (X := (sp68)))
private theorem fact727 : FirstCountableTopology (sp45) :=
  propLogic20 _ _ fact647 («conditional_rule.open-extension-first-countable» (X := (sp68)))
private theorem fact728 : SecondCountableTopology (sp45) :=
  propLogic20 _ _ fact648 («conditional_rule.open-extension-second-countable» (X := (sp68)))
private theorem fact729 : ¬(BaireSpace (sp45)) :=
  propLogic17 _ _ fact649 («conditional_rule.open-extension-baire» (X := (sp68)))
private theorem fact730 : T0Space (sp45) :=
  propLogic20 _ _ fact650 («conditional_rule.open-extension-t0» (X := (sp68)))
private theorem fact731 : ¬(TopologyByExample.TDSpace (sp8)) :=
  propLogic17 _ _ fact651 («conditional_rule.open-extension-t-d» (X := (sp29)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition732 : Nonempty (sp29) := by
  have h1504 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  let : Nonempty TopologyByExample.NatTopScottSpace := h1504
  have h1503 : Nonempty (sp29) := inferInstance
  exact h1503
private theorem fact733 : ¬(T1Space (sp8)) :=
  have _h1505 : Nonempty (sp29) := condition732
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp29)))
private theorem fact734 : ¬(TopologyByExample.KCSpace (sp8)) :=
  have _h1508 : Nonempty (sp29) := condition732
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp29)))
private theorem fact735 : ¬(T2Space (sp8)) :=
  have _h1511 : Nonempty (sp29) := condition732
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp29)))
private theorem fact736 : ¬(TopologyByExample.DSpace (sp8)) :=
  propLogic17 _ _ fact655 («conditional_rule.open-extension-d-space» (X := (sp29)))
private theorem fact737 : ¬(TopologyByExample.WellFilteredSpace (sp8)) :=
  propLogic17 _ _ fact656 («conditional_rule.open-extension-well-filtered» (X := (sp29)))
private theorem fact738 : ¬(TopologyByExample.SoberSpace (sp8)) :=
  propLogic17 _ _ fact657 («conditional_rule.open-extension-sober» (X := (sp29)))
private theorem fact739 : ¬(AlexandrovDiscrete (sp8)) :=
  propLogic17 _ _ fact658 («conditional_rule.open-extension-alexandrov» (X := (sp29)))
private theorem fact740 : TopologyByExample.ScottTopologySpace (sp8) :=
  propLogic20 _ _ fact659 («conditional_rule.open-extension-scott» (X := (sp29)))
private theorem fact741 : TopologyByExample.BSpace (sp8) :=
  propLogic20 _ _ fact661 («conditional_rule.open-extension-b-space» (X := (sp29)))
private theorem fact742 : TopologyByExample.CSpace (sp8) :=
  propLogic20 _ _ fact663 («conditional_rule.open-extension-c-space» (X := (sp29)))
private theorem fact743 : TopologyByExample.CoreCompactSpace (sp8) :=
  propLogic20 _ _ fact664 («conditional_rule.open-extension-core-compact» (X := (sp29)))
private theorem fact744 : CompactSpace (sp8) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp29)))
private theorem fact745 : LocallyCompactSpace (sp8) :=
  propLogic20 _ _ fact666 («conditional_rule.open-extension-locally-compact» (X := (sp29)))
private theorem fact746 : PrespectralSpace (sp8) :=
  propLogic20 _ _ fact667 («conditional_rule.open-extension-compact-open-basis» (X := (sp29)))
private theorem fact747 : TopologyByExample.CoherentSpace (sp8) :=
  propLogic20 _ _ fact669 («conditional_rule.open-extension-coherent» (X := (sp29)))
private theorem fact748 : ¬(TopologicalSpace.NoetherianSpace (sp8)) :=
  propLogic17 _ _ fact670 («conditional_rule.open-extension-noetherian» (X := (sp29)))
private theorem fact749 : ¬(ZeroDimensionalSpace (sp8)) :=
  have _h1540 : Nonempty (sp29) := condition732
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp29)))
private theorem fact750 : ¬(Finite (sp8)) :=
  propLogic17 _ _ fact672 («conditional_rule.open-extension-finite» (X := (sp29)))
private theorem fact751 : Countable (sp8) :=
  propLogic20 _ _ fact674 («conditional_rule.open-extension-countable» (X := (sp29)))
private theorem fact752 : FirstCountableTopology (sp8) :=
  propLogic20 _ _ fact675 («conditional_rule.open-extension-first-countable» (X := (sp29)))
private theorem fact753 : SecondCountableTopology (sp8) :=
  propLogic20 _ _ fact676 («conditional_rule.open-extension-second-countable» (X := (sp29)))
private theorem fact754 : ¬(BaireSpace (sp8)) :=
  propLogic17 _ _ fact677 («conditional_rule.open-extension-baire» (X := (sp29)))
private theorem fact755 : T0Space (sp8) :=
  propLogic20 _ _ fact678 («conditional_rule.open-extension-t0» (X := (sp29)))
private theorem fact756 : TopologyByExample.TDSpace (sp33) :=
  propLogic20 _ _ fact679 («conditional_rule.open-extension-t-d» (X := (sp60)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition757 : Nonempty (sp60) := by
  have h1558 : Nonempty TopologyByExample.KhalimskyLine := condition361
  let : Nonempty TopologyByExample.KhalimskyLine := h1558
  have h1557 : Nonempty (sp60) := inferInstance
  exact h1557
private theorem fact758 : ¬(T1Space (sp33)) :=
  have _h1559 : Nonempty (sp60) := condition757
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp60)))
private theorem fact759 : ¬(TopologyByExample.KCSpace (sp33)) :=
  have _h1562 : Nonempty (sp60) := condition757
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp60)))
private theorem fact760 : ¬(T2Space (sp33)) :=
  have _h1565 : Nonempty (sp60) := condition757
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp60)))
private theorem fact761 : ¬(TopologyByExample.DSpace (sp33)) :=
  propLogic17 _ _ Shared00.fact1202 («conditional_rule.open-extension-d-space» (X := (sp60)))
private theorem fact762 : ¬(TopologyByExample.WellFilteredSpace (sp33)) :=
  propLogic17 _ _ Shared00.fact1238 («conditional_rule.open-extension-well-filtered» (X := (sp60)))
private theorem fact763 : ¬(TopologyByExample.SoberSpace (sp33)) :=
  propLogic17 _ _ Shared00.fact1224 («conditional_rule.open-extension-sober» (X := (sp60)))
private theorem fact764 : AlexandrovDiscrete (sp33) :=
  propLogic20 _ _ fact680 («conditional_rule.open-extension-alexandrov» (X := (sp60)))
private theorem fact765 : TopologyByExample.ScottTopologySpace (sp33) :=
  propLogic20 _ _ Shared00.fact1220 («conditional_rule.open-extension-scott» (X := (sp60)))
private theorem fact766 : TopologyByExample.BSpace (sp33) :=
  propLogic20 _ _ fact660 («conditional_rule.open-extension-b-space» (X := (sp60)))
private theorem fact767 : TopologyByExample.CSpace (sp33) :=
  propLogic20 _ _ fact662 («conditional_rule.open-extension-c-space» (X := (sp60)))
private theorem fact768 : TopologyByExample.CoreCompactSpace (sp33) :=
  propLogic20 _ _ Shared00.fact1201 («conditional_rule.open-extension-core-compact» (X := (sp60)))
private theorem fact769 : CompactSpace (sp33) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp60)))
private theorem fact770 : LocallyCompactSpace (sp33) :=
  propLogic20 _ _ Shared00.fact1213 («conditional_rule.open-extension-locally-compact» (X := (sp60)))
private theorem fact771 : PrespectralSpace (sp33) :=
  propLogic20 _ _ Shared00.fact1198 («conditional_rule.open-extension-compact-open-basis» (X := (sp60)))
private theorem fact772 : TopologyByExample.CoherentSpace (sp33) :=
  propLogic20 _ _ fact668 («conditional_rule.open-extension-coherent» (X := (sp60)))
private theorem fact773 : ¬(TopologicalSpace.NoetherianSpace (sp33)) :=
  propLogic17 _ _ Shared00.fact1215 («conditional_rule.open-extension-noetherian» (X := (sp60)))
private theorem fact774 : ¬(ZeroDimensionalSpace (sp33)) :=
  have _h1594 : Nonempty (sp60) := condition757
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp60)))
private theorem fact775 : ¬(Finite (sp33)) :=
  propLogic17 _ _ Shared00.fact1204 («conditional_rule.open-extension-finite» (X := (sp60)))
private theorem fact776 : Countable (sp33) :=
  propLogic20 _ _ fact673 («conditional_rule.open-extension-countable» (X := (sp60)))
private theorem fact777 : FirstCountableTopology (sp33) :=
  propLogic20 _ _ Shared00.fact1206 («conditional_rule.open-extension-first-countable» (X := (sp60)))
private theorem fact778 : SecondCountableTopology (sp33) :=
  propLogic20 _ _ Shared00.fact1223 («conditional_rule.open-extension-second-countable» (X := (sp60)))
private theorem fact779 : ¬(BaireSpace (sp33)) :=
  propLogic17 _ _ Shared00.fact1190 («conditional_rule.open-extension-baire» (X := (sp60)))
private theorem fact780 : T0Space (sp33) :=
  propLogic20 _ _ Shared00.fact1227 («conditional_rule.open-extension-t0» (X := (sp60)))
private theorem fact781 : TopologyByExample.TDSpace (sp5) :=
  propLogic20 _ _ Shared01.fact1311 («conditional_rule.closed-extension-t-d» (X := (sp24)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition782 : Nonempty (sp71) := by
  have h1612 : Nonempty (sp71) := inferInstance
  exact h1612
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition783 : Nonempty (sp24) := by
  have h1613 : Nonempty (sp71) := condition782
  let : Nonempty (sp71) := h1613
  have h1611 : Nonempty (sp24) := inferInstance
  exact h1611
private theorem fact784 : ¬(T1Space (sp5)) :=
  have _h1614 : Nonempty (sp24) := condition783
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp24)))
private theorem fact785 : ¬(TopologyByExample.KCSpace (sp5)) :=
  have _h1617 : Nonempty (sp24) := condition783
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp24)))
private theorem fact786 : ¬(T2Space (sp5)) :=
  have _h1620 : Nonempty (sp24) := condition783
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp24)))
private theorem fact787 : ¬(TopologyByExample.DSpace (sp5)) :=
  propLogic17 _ _ Shared01.fact1305 («conditional_rule.closed-extension-d-space» (X := (sp24)))
private theorem fact788 : ¬(TopologyByExample.WellFilteredSpace (sp5)) :=
  propLogic17 _ _ fact31 («conditional_rule.closed-extension-well-filtered» (X := (sp24)))
private theorem fact789 : ¬(TopologyByExample.SoberSpace (sp5)) :=
  propLogic17 _ _ fact33 («conditional_rule.closed-extension-sober» (X := (sp24)))
private theorem fact790 : ¬(AlexandrovDiscrete (sp5)) :=
  propLogic16 _ _ fact36 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp24)))
private theorem fact791 : ¬(TopologyByExample.ScottTopologySpace (sp5)) :=
  propLogic26 _ _ _ fact38 («conditional_rule.closed-extension-scott» (X := (sp24)))
private theorem fact792 : ¬(TopologyByExample.BSpace (sp5)) :=
  propLogic17 _ _ fact49 («conditional_rule.closed-extension-b-space» (X := (sp24)))
private theorem fact793 : ¬(TopologyByExample.CSpace (sp5)) :=
  propLogic17 _ _ fact51 («conditional_rule.closed-extension-c-space» (X := (sp24)))
private theorem fact794 : TopologyByExample.CoreCompactSpace (sp5) :=
  propLogic20 _ _ Shared01.fact1303 («conditional_rule.closed-extension-core-compact» (X := (sp24)))
private theorem fact795 : ¬(CompactSpace (sp5)) :=
  propLogic17 _ _ fact53 («conditional_rule.closed-extension-compact» (X := (sp24)))
private theorem fact796 : LocallyCompactSpace (sp5) :=
  propLogic20 _ _ fact57 («conditional_rule.closed-extension-locally-compact» (X := (sp24)))
private theorem fact797 : ¬(PrespectralSpace (sp5)) :=
  propLogic17 _ _ fact58 («conditional_rule.closed-extension-compact-open-basis» (X := (sp24)))
private theorem fact798 : ¬(TopologyByExample.CoherentSpace (sp5)) :=
  propLogic17 _ _ fact60 («conditional_rule.closed-extension-coherent» (X := (sp24)))
private theorem fact799 : ¬(TopologicalSpace.NoetherianSpace (sp5)) :=
  propLogic17 _ _ fact65 («conditional_rule.closed-extension-noetherian» (X := (sp24)))
private theorem fact800 : ¬(ZeroDimensionalSpace (sp5)) :=
  have _h1649 : Nonempty (sp24) := condition783
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp24)))
private theorem fact801 : ¬(Finite (sp5)) :=
  propLogic17 _ _ fact69 («conditional_rule.closed-extension-finite» (X := (sp24)))
private theorem fact802 : ¬(Countable (sp5)) :=
  propLogic17 _ _ fact74 («conditional_rule.closed-extension-countable» (X := (sp24)))
private theorem fact803 : ¬(FirstCountableTopology (sp5)) :=
  propLogic17 _ _ fact79 («conditional_rule.closed-extension-first-countable» (X := (sp24)))
private theorem fact804 : ¬(SecondCountableTopology (sp5)) :=
  propLogic17 _ _ fact82 («conditional_rule.closed-extension-second-countable» (X := (sp24)))
private theorem fact805 : BaireSpace (sp5) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp24)))
private theorem fact806 : T0Space (sp5) :=
  propLogic20 _ _ Shared01.fact1315 («conditional_rule.closed-extension-t0» (X := (sp24)))
private theorem fact807 : LocallyCompactSpace (TopologyByExample.ClosedExtension (sp20)) :=
  propLogic20 _ _ fact91 («conditional_rule.closed-extension-locally-compact» (X := (sp20)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition808 : Nonempty TopologyByExample.SpecRealSpace := by
  have h1667 : Nonempty TopologyByExample.SpecRealSpace := inferInstance
  exact h1667
private theorem fact809 : ¬(TopologyByExample.TDSpace (sp54)) :=
  have _h1666 : Nonempty (sp72) := condition24
  have _h1668 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic28 _ _ _ Shared02.fact885 («conditional_rule.product-t-d» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact810 : ¬(T1Space (sp54)) :=
  have _h1671 : Nonempty (sp72) := condition24
  have _h1672 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic28 _ _ _ Shared02.fact1023 («conditional_rule.product-t1» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact811 : ¬(TopologyByExample.KCSpace (sp54)) :=
  have _h1675 : Nonempty (sp72) := condition24
  have _h1676 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic62 _ _ _ Shared00.fact351 («conditional_rule.product-kc-space-factors» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact812 : ¬(T2Space (sp54)) :=
  have _h1679 : Nonempty (sp72) := condition24
  have _h1680 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic14 _ _ _ Shared00.fact355 («conditional_rule.product-t2» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact813 : TopologyByExample.DSpace (sp54) :=
  propLogic18 _ _ _ Shared02.fact1408 Shared02.fact1013 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact814 : TopologyByExample.WellFilteredSpace (sp54) :=
  propLogic18 _ _ _ Shared00.fact356 Shared02.fact866 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact815 : TopologyByExample.SoberSpace (sp54) :=
  propLogic18 _ _ _ Shared00.fact353 Shared02.fact865 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact816 : ¬(AlexandrovDiscrete (sp54)) :=
  have _h1689 : Nonempty (sp72) := condition24
  have _h1690 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic14 _ _ _ Shared00.fact332 («conditional_rule.product-alexandrov» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact817 : ¬(TopologyByExample.ScottTopologySpace (sp54)) :=
  have _h1693 : Nonempty (sp72) := condition24
  have _h1694 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic31 _ _ _ _ _ Shared00.fact352 («conditional_rule.product-scott-transfers» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact818 : ¬(TopologyByExample.BSpace (sp54)) :=
  have _h1697 : Nonempty (sp72) := condition24
  have _h1698 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.product-b-space» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact819 : ¬(TopologyByExample.CSpace (sp54)) :=
  have _h1701 : Nonempty (sp72) := condition24
  have _h1702 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic14 _ _ _ Shared00.fact337 («conditional_rule.product-c-space» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact820 : TopologyByExample.CoreCompactSpace (sp54) :=
  propLogic18 _ _ _ Shared02.fact1398 Shared02.fact874 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact821 : ¬(CompactSpace (sp54)) :=
  have _h1707 : Nonempty (sp72) := condition24
  have _h1708 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic14 _ _ _ Shared02.fact1391 («conditional_rule.product-compact» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact822 : LocallyCompactSpace (sp54) :=
  propLogic18 _ _ _ Shared02.fact1397 Shared02.fact864 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact823 : ¬(PrespectralSpace (sp54)) :=
  have _h1713 : Nonempty (sp72) := condition24
  have _h1714 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic14 _ _ _ Shared02.fact1394 («conditional_rule.product-compact-open-basis» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact824 : ¬(TopologyByExample.CoherentSpace (sp54)) :=
  have _h1717 : Nonempty (sp72) := condition24
  have _h1718 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic61 _ _ _ _ _ Shared02.fact1386 («conditional_rule.product-coherent-transfers» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact825 : ¬(TopologicalSpace.NoetherianSpace (sp54)) :=
  have _h1721 : Nonempty (sp72) := condition24
  have _h1722 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic14 _ _ _ Shared02.fact1415 («conditional_rule.product-noetherian» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact826 : ¬(ZeroDimensionalSpace (sp54)) :=
  have _h1725 : Nonempty (sp72) := condition24
  have _h1726 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic14 _ _ _ Shared00.fact357 («conditional_rule.product-zero-dimensional» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact827 : ¬(Finite (sp54)) :=
  have _h1729 : Nonempty (sp72) := condition24
  have _h1730 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.product-finite» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact828 : ¬(Countable (sp54)) :=
  have _h1733 : Nonempty (sp72) := condition24
  have _h1734 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic14 _ _ _ Shared02.fact1404 («conditional_rule.product-countable» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact829 : ¬(FirstCountableTopology (sp54)) :=
  have _h1737 : Nonempty (sp72) := condition24
  propLogic24 _ _ Shared02.fact855 («conditional_rule.product-first-countable-second-factor» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact830 : ¬(SecondCountableTopology (sp54)) :=
  have _h1740 : Nonempty (sp72) := condition24
  propLogic24 _ _ Shared02.fact982 («conditional_rule.product-second-countable-second-factor» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact831 : BaireSpace (sp54) :=
  have _h1743 : Nonempty (sp72) := condition24
  have _h1744 : Nonempty TopologyByExample.SpecRealSpace := condition808
  propLogic63 _ _ _ _ _ _ _ Shared00.fact334 Shared02.fact864 Shared02.fact866 («conditional_rule.product-baire-transfers» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact832 : T0Space (sp54) :=
  propLogic18 _ _ _ Shared02.fact1425 Shared02.fact887 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp72)) (Y := (TopologyByExample.SpecRealSpace)))
private theorem fact833 : TopologyByExample.TDSpace (sp46) :=
  propLogic18 _ _ _ Shared01.fact1308 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition834 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := by
  have h1752 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := inferInstance
  exact h1752
private theorem fact835 : ¬(T1Space (sp46)) :=
  have _h1751 : Nonempty (sp71) := condition782
  have _h1753 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic28 _ _ _ Shared03.fact405 («conditional_rule.product-t1» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact836 : ¬(TopologyByExample.KCSpace (sp46)) :=
  have _h1756 : Nonempty (sp71) := condition782
  have _h1757 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic72 _ _ _ Shared03.fact399 («conditional_rule.product-kc-space-factors» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact837 : ¬(T2Space (sp46)) :=
  have _h1760 : Nonempty (sp71) := condition782
  have _h1761 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic28 _ _ _ Shared03.fact406 («conditional_rule.product-t2» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact838 : TopologyByExample.DSpace (sp71) :=
  propLogic7 _ _ Shared01.fact1307 (fun _ ↦ «conditional_rule.t1-implies-d-space» (X := (sp71)))
private theorem fact839 : TopologyByExample.DSpace (sp46) :=
  propLogic18 _ _ _ fact838 Shared03.fact396 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact840 : TopologyByExample.WellFilteredSpace (sp71) :=
  propLogic55 _ _ _ _ _ _ _ _ _ _ Shared01.fact1295 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact841 : TopologyByExample.WellFilteredSpace (sp46) :=
  propLogic18 _ _ _ fact840 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact842 : TopologyByExample.SoberSpace (sp46) :=
  propLogic18 _ _ _ fact54 Shared03.fact402 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact843 : ¬(AlexandrovDiscrete (sp46)) :=
  have _h1774 : Nonempty (sp71) := condition782
  have _h1775 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ fact35 («conditional_rule.product-alexandrov» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact844 : ¬(TopologyByExample.ScottTopologySpace (sp46)) :=
  have _h1778 : Nonempty (sp71) := condition782
  have _h1779 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic31 _ _ _ _ _ fact37 («conditional_rule.product-scott-transfers» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact845 : ¬(TopologyByExample.BSpace (sp46)) :=
  have _h1782 : Nonempty (sp71) := condition782
  have _h1783 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ fact48 («conditional_rule.product-b-space» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact846 : ¬(TopologyByExample.CSpace (sp46)) :=
  have _h1786 : Nonempty (sp71) := condition782
  have _h1787 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ fact50 («conditional_rule.product-c-space» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact847 : TopologyByExample.CoreCompactSpace (sp46) :=
  propLogic18 _ _ _ Shared01.fact1301 Shared03.fact394 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact848 : CompactSpace (sp71) :=
  propLogic5 _ («conditional_rule.one-point-compactification-compact» (X := (TopologyByExample.OpenLongRay)))
private theorem fact849 : CompactSpace (sp46) :=
  propLogic18 _ _ _ fact848 Shared03.fact391 (fun _ _ ↦ «conditional_rule.product-compact.forward» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact850 : LocallyCompactSpace (sp46) :=
  propLogic18 _ _ _ fact55 Shared03.fact393 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact851 : ¬(PrespectralSpace (sp46)) :=
  have _h1798 : Nonempty (sp71) := condition782
  have _h1799 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ fact47 («conditional_rule.product-compact-open-basis» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact852 : ¬(TopologyByExample.CoherentSpace (sp46)) :=
  have _h1802 : Nonempty (sp71) := condition782
  have _h1803 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic58 _ _ _ _ _ Shared03.fact390 («conditional_rule.product-coherent-transfers» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact853 : ¬(TopologicalSpace.NoetherianSpace (sp46)) :=
  have _h1806 : Nonempty (sp71) := condition782
  have _h1807 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ fact64 («conditional_rule.product-noetherian» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact854 : ¬(ZeroDimensionalSpace (sp46)) :=
  have _h1810 : Nonempty (sp71) := condition782
  have _h1811 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ fact46 («conditional_rule.product-zero-dimensional» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact855 : ¬(Finite (sp46)) :=
  have _h1814 : Nonempty (sp71) := condition782
  have _h1815 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ fact68 («conditional_rule.product-finite» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact856 : ¬(Countable (sp46)) :=
  have _h1818 : Nonempty (sp71) := condition782
  have _h1819 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ fact73 («conditional_rule.product-countable» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact857 : ¬(FirstCountableTopology (sp46)) :=
  have _h1822 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic24 _ _ fact78 («conditional_rule.product-first-countable-first-factor» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact858 : ¬(SecondCountableTopology (sp46)) :=
  have _h1825 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic24 _ _ fact81 («conditional_rule.product-second-countable-first-factor» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact859 : BaireSpace TopologyByExample.OpenLongRay :=
  propLogic18 _ _ _ Shared01.fact1298 Shared01.fact1297 (fun _ _ ↦ «conditional_rule.regular-weakly-locally-compact-implies-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact860 : BaireSpace (sp71) :=
  propLogic47 _ _ fact859 («conditional_rule.one-point-compactification-baire» (X := (TopologyByExample.OpenLongRay)))
private theorem fact861 : BaireSpace (sp46) :=
  have _h1832 : Nonempty (sp71) := condition782
  have _h1833 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic63 _ _ _ _ _ _ _ fact860 Shared03.fact393 Shared03.fact408 («conditional_rule.product-baire-transfers» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact862 : T0Space (sp46) :=
  propLogic18 _ _ _ Shared01.fact1313 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp71)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact863 : TopologyByExample.TDSpace (sp58) :=
  propLogic20 _ _ Shared01.fact1308 («conditional_rule.open-extension-t-d» (X := (sp71)))
private theorem fact864 : ¬(T1Space (sp58)) :=
  have _h1840 : Nonempty (sp71) := condition782
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp71)))
private theorem fact865 : ¬(TopologyByExample.KCSpace (sp58)) :=
  have _h1843 : Nonempty (sp71) := condition782
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp71)))
private theorem fact866 : ¬(T2Space (sp58)) :=
  have _h1846 : Nonempty (sp71) := condition782
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp71)))
private theorem fact867 : TopologyByExample.DSpace (sp58) :=
  propLogic20 _ _ fact838 («conditional_rule.open-extension-d-space» (X := (sp71)))
private theorem fact868 : TopologyByExample.WellFilteredSpace (sp58) :=
  propLogic20 _ _ fact840 («conditional_rule.open-extension-well-filtered» (X := (sp71)))
private theorem fact869 : TopologyByExample.SoberSpace (sp58) :=
  propLogic20 _ _ fact54 («conditional_rule.open-extension-sober» (X := (sp71)))
private theorem fact870 : ¬(AlexandrovDiscrete (sp58)) :=
  propLogic17 _ _ fact35 («conditional_rule.open-extension-alexandrov» (X := (sp71)))
private theorem fact871 : ¬(TopologyByExample.ScottTopologySpace (sp58)) :=
  propLogic17 _ _ fact37 («conditional_rule.open-extension-scott» (X := (sp71)))
private theorem fact872 : ¬(TopologyByExample.BSpace (sp58)) :=
  propLogic17 _ _ fact48 («conditional_rule.open-extension-b-space» (X := (sp71)))
private theorem fact873 : ¬(TopologyByExample.CSpace (sp58)) :=
  propLogic17 _ _ fact50 («conditional_rule.open-extension-c-space» (X := (sp71)))
private theorem fact874 : TopologyByExample.CoreCompactSpace (sp58) :=
  propLogic20 _ _ Shared01.fact1301 («conditional_rule.open-extension-core-compact» (X := (sp71)))
private theorem fact875 : CompactSpace (sp58) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp71)))
private theorem fact876 : LocallyCompactSpace (sp58) :=
  propLogic20 _ _ fact55 («conditional_rule.open-extension-locally-compact» (X := (sp71)))
private theorem fact877 : ¬(PrespectralSpace (sp58)) :=
  propLogic17 _ _ fact47 («conditional_rule.open-extension-compact-open-basis» (X := (sp71)))
private theorem fact878 : TopologyByExample.CoherentSpace (sp71) :=
  propLogic48 _ _ _ _ _ _ _ _ _ _ Shared01.fact1295 («conditional_rule.one-point-compactification-domain-transfers» (X := (TopologyByExample.OpenLongRay)))
private theorem fact879 : TopologyByExample.CoherentSpace (sp58) :=
  propLogic20 _ _ fact878 («conditional_rule.open-extension-coherent» (X := (sp71)))
private theorem fact880 : ¬(TopologicalSpace.NoetherianSpace (sp58)) :=
  propLogic17 _ _ fact64 («conditional_rule.open-extension-noetherian» (X := (sp71)))
private theorem fact881 : ¬(ZeroDimensionalSpace (sp58)) :=
  have _h1877 : Nonempty (sp71) := condition782
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp71)))
private theorem fact882 : ¬(Finite (sp58)) :=
  propLogic17 _ _ fact68 («conditional_rule.open-extension-finite» (X := (sp71)))
private theorem fact883 : ¬(Countable (sp58)) :=
  propLogic17 _ _ fact73 («conditional_rule.open-extension-countable» (X := (sp71)))
private theorem fact884 : ¬(FirstCountableTopology (sp58)) :=
  propLogic17 _ _ fact78 («conditional_rule.open-extension-first-countable» (X := (sp71)))
private theorem fact885 : ¬(SecondCountableTopology (sp58)) :=
  propLogic17 _ _ fact81 («conditional_rule.open-extension-second-countable» (X := (sp71)))
private theorem fact886 : BaireSpace (sp58) :=
  propLogic20 _ _ fact860 («conditional_rule.open-extension-baire» (X := (sp71)))
private theorem fact887 : T0Space (sp58) :=
  propLogic20 _ _ Shared01.fact1313 («conditional_rule.open-extension-t0» (X := (sp71)))
private theorem fact888 : T2Space (sp71) :=
  propLogic126 _ _ _ Shared01.fact1295 Shared01.fact1297 («conditional_rule.one-point-compactification-t2» (X := (TopologyByExample.OpenLongRay)))
private theorem fact889 : TopologyByExample.TDSpace (sp16) :=
  propLogic20 _ _ fact140 («conditional_rule.closed-extension-t-d» (X := (sp39)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition890 : Nonempty (sp39) := by
  have h1897 : Nonempty TopologyByExample.LongRay := condition237
  let : Nonempty TopologyByExample.LongRay := h1897
  have h1896 : Nonempty (sp39) := inferInstance
  exact h1896
private theorem fact891 : ¬(T1Space (sp16)) :=
  have _h1898 : Nonempty (sp39) := condition890
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp39)))
private theorem fact892 : ¬(TopologyByExample.KCSpace (sp16)) :=
  have _h1901 : Nonempty (sp39) := condition890
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp39)))
private theorem fact893 : ¬(T2Space (sp16)) :=
  have _h1904 : Nonempty (sp39) := condition890
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp39)))
private theorem fact894 : TopologyByExample.DSpace (sp16) :=
  propLogic20 _ _ fact144 («conditional_rule.closed-extension-d-space» (X := (sp39)))
private theorem fact895 : ¬(TopologyByExample.WellFilteredSpace (sp16)) :=
  propLogic17 _ _ fact145 («conditional_rule.closed-extension-well-filtered» (X := (sp39)))
private theorem fact896 : ¬(TopologyByExample.SoberSpace (sp16)) :=
  propLogic17 _ _ fact146 («conditional_rule.closed-extension-sober» (X := (sp39)))
private theorem fact897 : ¬(AlexandrovDiscrete (sp16)) :=
  propLogic16 _ _ fact147 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp39)))
private theorem fact898 : ¬(TopologyByExample.ScottTopologySpace (sp16)) :=
  propLogic26 _ _ _ fact148 («conditional_rule.closed-extension-scott» (X := (sp39)))
private theorem fact899 : ¬(TopologyByExample.BSpace (sp16)) :=
  propLogic17 _ _ fact149 («conditional_rule.closed-extension-b-space» (X := (sp39)))
private theorem fact900 : ¬(TopologyByExample.CSpace (sp16)) :=
  propLogic17 _ _ fact150 («conditional_rule.closed-extension-c-space» (X := (sp39)))
private theorem fact901 : TopologyByExample.CoreCompactSpace (sp16) :=
  propLogic20 _ _ fact151 («conditional_rule.closed-extension-core-compact» (X := (sp39)))
private theorem fact902 : ¬(CompactSpace (sp16)) :=
  propLogic17 _ _ fact152 («conditional_rule.closed-extension-compact» (X := (sp39)))
private theorem fact903 : LocallyCompactSpace (sp16) :=
  propLogic20 _ _ fact153 («conditional_rule.closed-extension-locally-compact» (X := (sp39)))
private theorem fact904 : ¬(PrespectralSpace (sp16)) :=
  propLogic17 _ _ fact154 («conditional_rule.closed-extension-compact-open-basis» (X := (sp39)))
private theorem fact905 : ¬(TopologyByExample.CoherentSpace (sp16)) :=
  propLogic17 _ _ fact155 («conditional_rule.closed-extension-coherent» (X := (sp39)))
private theorem fact906 : ¬(TopologicalSpace.NoetherianSpace (sp16)) :=
  propLogic17 _ _ fact156 («conditional_rule.closed-extension-noetherian» (X := (sp39)))
private theorem fact907 : ¬(ZeroDimensionalSpace (sp16)) :=
  have _h1933 : Nonempty (sp39) := condition890
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp39)))
private theorem fact908 : ¬(Finite (sp16)) :=
  propLogic17 _ _ fact158 («conditional_rule.closed-extension-finite» (X := (sp39)))
private theorem fact909 : ¬(Countable (sp16)) :=
  propLogic17 _ _ fact159 («conditional_rule.closed-extension-countable» (X := (sp39)))
private theorem fact910 : FirstCountableTopology (sp16) :=
  propLogic20 _ _ fact160 («conditional_rule.closed-extension-first-countable» (X := (sp39)))
private theorem fact911 : ¬(SecondCountableTopology (sp16)) :=
  propLogic17 _ _ fact161 («conditional_rule.closed-extension-second-countable» (X := (sp39)))
private theorem fact912 : BaireSpace (sp16) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp39)))
private theorem fact913 : T0Space (sp16) :=
  propLogic20 _ _ fact163 («conditional_rule.closed-extension-t0» (X := (sp39)))
private theorem fact914 : TopologyByExample.TDSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact369 Shared03.fact404 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact915 : ¬(T1Space (sp55)) :=
  have _h1950 : Nonempty TopologyByExample.LongRay := condition237
  have _h1951 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic28 _ _ _ Shared03.fact405 («conditional_rule.product-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact916 : ¬(TopologyByExample.KCSpace (sp55)) :=
  have _h1954 : Nonempty TopologyByExample.LongRay := condition237
  have _h1955 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic72 _ _ _ Shared03.fact399 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact917 : ¬(T2Space (sp55)) :=
  have _h1958 : Nonempty TopologyByExample.LongRay := condition237
  have _h1959 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic28 _ _ _ Shared03.fact406 («conditional_rule.product-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact918 : TopologyByExample.DSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact378 Shared03.fact396 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact919 : TopologyByExample.WellFilteredSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact386 Shared03.fact408 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact920 : TopologyByExample.SoberSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact384 Shared03.fact402 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact921 : ¬(AlexandrovDiscrete (sp55)) :=
  have _h1968 : Nonempty TopologyByExample.LongRay := condition237
  have _h1969 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ Shared03.fact356 («conditional_rule.product-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact922 : ¬(TopologyByExample.ScottTopologySpace (sp55)) :=
  have _h1972 : Nonempty TopologyByExample.LongRay := condition237
  have _h1973 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic31 _ _ _ _ _ Shared03.fact382 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact923 : ¬(TopologyByExample.BSpace (sp55)) :=
  have _h1976 : Nonempty TopologyByExample.LongRay := condition237
  have _h1977 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ Shared03.fact363 («conditional_rule.product-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact924 : ¬(TopologyByExample.CSpace (sp55)) :=
  have _h1980 : Nonempty TopologyByExample.LongRay := condition237
  have _h1981 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ Shared03.fact370 («conditional_rule.product-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact925 : TopologyByExample.CoreCompactSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact374 Shared03.fact394 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact926 : ¬(CompactSpace (sp55)) :=
  have _h1986 : Nonempty TopologyByExample.LongRay := condition237
  have _h1987 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ Shared03.fact372 («conditional_rule.product-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact927 : LocallyCompactSpace (sp55) :=
  propLogic18 _ _ _ Shared03.fact373 Shared03.fact393 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact928 : ¬(PrespectralSpace (sp55)) :=
  have _h1992 : Nonempty TopologyByExample.LongRay := condition237
  have _h1993 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ Shared03.fact362 («conditional_rule.product-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact929 : ¬(TopologyByExample.CoherentSpace (sp55)) :=
  have _h1996 : Nonempty TopologyByExample.LongRay := condition237
  have _h1997 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic58 _ _ _ _ _ Shared03.fact390 («conditional_rule.product-coherent-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact930 : ¬(TopologicalSpace.NoetherianSpace (sp55)) :=
  have _h2000 : Nonempty TopologyByExample.LongRay := condition237
  have _h2001 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ Shared03.fact381 («conditional_rule.product-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact931 : ¬(ZeroDimensionalSpace (sp55)) :=
  have _h2004 : Nonempty TopologyByExample.LongRay := condition237
  have _h2005 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ Shared03.fact361 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact932 : ¬(Finite (sp55)) :=
  have _h2008 : Nonempty TopologyByExample.LongRay := condition237
  have _h2009 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ Shared03.fact379 («conditional_rule.product-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact933 : ¬(Countable (sp55)) :=
  have _h2012 : Nonempty TopologyByExample.LongRay := condition237
  have _h2013 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic14 _ _ _ Shared03.fact377 («conditional_rule.product-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact934 : FirstCountableTopology (sp55) :=
  propLogic18 _ _ _ Shared03.fact380 Shared03.fact398 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact935 : ¬(SecondCountableTopology (sp55)) :=
  have _h2018 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic24 _ _ Shared03.fact383 («conditional_rule.product-second-countable-first-factor» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact936 : BaireSpace (sp55) :=
  have _h2021 : Nonempty TopologyByExample.LongRay := condition237
  have _h2022 : Nonempty TopologyByExample.NonCoherentAlexandrovSpace := condition834
  propLogic63 _ _ _ _ _ _ _ Shared03.fact368 Shared03.fact393 Shared03.fact408 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact937 : T0Space (sp55) :=
  propLogic18 _ _ _ Shared03.fact385 Shared03.fact403 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NonCoherentAlexandrovSpace)))
private theorem fact938 : ¬(TopologyByExample.TDSpace (sp21)) :=
  propLogic17 _ _ fact164 («conditional_rule.closed-extension-t-d» (X := (sp43)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition939 : Nonempty (sp43) := by
  have h2030 : Nonempty TopologyByExample.LongRay := condition237
  let : Nonempty TopologyByExample.LongRay := h2030
  have h2029 : Nonempty (sp43) := inferInstance
  exact h2029
private theorem fact940 : ¬(T1Space (sp21)) :=
  have _h2031 : Nonempty (sp43) := condition939
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp43)))
private theorem fact941 : ¬(TopologyByExample.KCSpace (sp21)) :=
  have _h2034 : Nonempty (sp43) := condition939
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp43)))
private theorem fact942 : ¬(T2Space (sp21)) :=
  have _h2037 : Nonempty (sp43) := condition939
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp43)))
private theorem fact943 : TopologyByExample.DSpace (sp21) :=
  propLogic20 _ _ fact168 («conditional_rule.closed-extension-d-space» (X := (sp43)))
private theorem fact944 : ¬(TopologyByExample.WellFilteredSpace (sp21)) :=
  propLogic17 _ _ fact169 («conditional_rule.closed-extension-well-filtered» (X := (sp43)))
private theorem fact945 : ¬(TopologyByExample.SoberSpace (sp21)) :=
  propLogic17 _ _ fact170 («conditional_rule.closed-extension-sober» (X := (sp43)))
private theorem fact946 : ¬(AlexandrovDiscrete (sp21)) :=
  propLogic16 _ _ fact171 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp43)))
private theorem fact947 : ¬(TopologyByExample.ScottTopologySpace (sp21)) :=
  propLogic26 _ _ _ fact172 («conditional_rule.closed-extension-scott» (X := (sp43)))
private theorem fact948 : ¬(TopologyByExample.BSpace (sp21)) :=
  propLogic17 _ _ fact173 («conditional_rule.closed-extension-b-space» (X := (sp43)))
private theorem fact949 : ¬(TopologyByExample.CSpace (sp21)) :=
  propLogic17 _ _ fact174 («conditional_rule.closed-extension-c-space» (X := (sp43)))
private theorem fact950 : TopologyByExample.CoreCompactSpace (sp21) :=
  propLogic20 _ _ fact175 («conditional_rule.closed-extension-core-compact» (X := (sp43)))
private theorem fact951 : ¬(CompactSpace (sp21)) :=
  propLogic17 _ _ fact176 («conditional_rule.closed-extension-compact» (X := (sp43)))
private theorem fact952 : LocallyCompactSpace (sp21) :=
  propLogic20 _ _ fact177 («conditional_rule.closed-extension-locally-compact» (X := (sp43)))
private theorem fact953 : ¬(PrespectralSpace (sp21)) :=
  propLogic17 _ _ fact178 («conditional_rule.closed-extension-compact-open-basis» (X := (sp43)))
private theorem fact954 : TopologyByExample.CoherentSpace (sp21) :=
  propLogic20 _ _ fact179 («conditional_rule.closed-extension-coherent» (X := (sp43)))
private theorem fact955 : ¬(TopologicalSpace.NoetherianSpace (sp21)) :=
  propLogic17 _ _ fact180 («conditional_rule.closed-extension-noetherian» (X := (sp43)))
private theorem fact956 : ¬(ZeroDimensionalSpace (sp21)) :=
  have _h2066 : Nonempty (sp43) := condition939
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp43)))
private theorem fact957 : ¬(Finite (sp21)) :=
  propLogic17 _ _ fact182 («conditional_rule.closed-extension-finite» (X := (sp43)))
private theorem fact958 : ¬(Countable (sp21)) :=
  propLogic17 _ _ fact183 («conditional_rule.closed-extension-countable» (X := (sp43)))
private theorem fact959 : FirstCountableTopology (sp21) :=
  propLogic20 _ _ fact184 («conditional_rule.closed-extension-first-countable» (X := (sp43)))
private theorem fact960 : ¬(SecondCountableTopology (sp21)) :=
  propLogic17 _ _ fact185 («conditional_rule.closed-extension-second-countable» (X := (sp43)))
private theorem fact961 : BaireSpace (sp21) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp43)))
private theorem fact962 : T0Space (sp21) :=
  propLogic20 _ _ fact187 («conditional_rule.closed-extension-t0» (X := (sp43)))
private theorem fact963 : TopologyByExample.TDSpace (sp48) :=
  propLogic20 _ _ fact212 («conditional_rule.closed-extension-t-d» (X := (sp70)))
private theorem fact964 : ¬(T1Space (sp48)) :=
  have _h2083 : Nonempty (sp70) := condition238
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp70)))
private theorem fact965 : ¬(TopologyByExample.KCSpace (sp48)) :=
  have _h2086 : Nonempty (sp70) := condition238
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp70)))
private theorem fact966 : ¬(T2Space (sp48)) :=
  have _h2089 : Nonempty (sp70) := condition238
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp70)))
private theorem fact967 : TopologyByExample.DSpace (sp48) :=
  propLogic20 _ _ fact216 («conditional_rule.closed-extension-d-space» (X := (sp70)))
private theorem fact968 : ¬(TopologyByExample.WellFilteredSpace (sp48)) :=
  propLogic17 _ _ fact217 («conditional_rule.closed-extension-well-filtered» (X := (sp70)))
private theorem fact969 : ¬(TopologyByExample.SoberSpace (sp48)) :=
  propLogic17 _ _ fact218 («conditional_rule.closed-extension-sober» (X := (sp70)))
private theorem fact970 : ¬(AlexandrovDiscrete (sp48)) :=
  propLogic16 _ _ fact219 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp70)))
private theorem fact971 : ¬(TopologyByExample.ScottTopologySpace (sp48)) :=
  propLogic26 _ _ _ fact220 («conditional_rule.closed-extension-scott» (X := (sp70)))
private theorem fact972 : ¬(TopologyByExample.BSpace (sp48)) :=
  propLogic17 _ _ fact221 («conditional_rule.closed-extension-b-space» (X := (sp70)))
private theorem fact973 : ¬(TopologyByExample.CSpace (sp48)) :=
  propLogic17 _ _ fact222 («conditional_rule.closed-extension-c-space» (X := (sp70)))
private theorem fact974 : TopologyByExample.CoreCompactSpace (sp48) :=
  propLogic20 _ _ fact223 («conditional_rule.closed-extension-core-compact» (X := (sp70)))
private theorem fact975 : ¬(CompactSpace (sp48)) :=
  propLogic17 _ _ fact224 («conditional_rule.closed-extension-compact» (X := (sp70)))
private theorem fact976 : LocallyCompactSpace (sp48) :=
  propLogic20 _ _ fact225 («conditional_rule.closed-extension-locally-compact» (X := (sp70)))
private theorem fact977 : ¬(PrespectralSpace (sp48)) :=
  propLogic17 _ _ fact226 («conditional_rule.closed-extension-compact-open-basis» (X := (sp70)))
private theorem fact978 : TopologyByExample.CoherentSpace (sp48) :=
  propLogic20 _ _ fact227 («conditional_rule.closed-extension-coherent» (X := (sp70)))
private theorem fact979 : ¬(TopologicalSpace.NoetherianSpace (sp48)) :=
  propLogic17 _ _ fact228 («conditional_rule.closed-extension-noetherian» (X := (sp70)))
private theorem fact980 : ¬(ZeroDimensionalSpace (sp48)) :=
  have _h2118 : Nonempty (sp70) := condition238
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp70)))
private theorem fact981 : ¬(Finite (sp48)) :=
  propLogic17 _ _ fact230 («conditional_rule.closed-extension-finite» (X := (sp70)))
private theorem fact982 : ¬(Countable (sp48)) :=
  propLogic17 _ _ fact231 («conditional_rule.closed-extension-countable» (X := (sp70)))
private theorem fact983 : FirstCountableTopology (sp48) :=
  propLogic20 _ _ fact232 («conditional_rule.closed-extension-first-countable» (X := (sp70)))
private theorem fact984 : ¬(SecondCountableTopology (sp48)) :=
  propLogic17 _ _ fact233 («conditional_rule.closed-extension-second-countable» (X := (sp70)))
private theorem fact985 : BaireSpace (sp48) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp70)))
private theorem fact986 : T0Space (sp48) :=
  propLogic20 _ _ fact235 («conditional_rule.closed-extension-t0» (X := (sp70)))
private theorem fact987 : ¬(TopologyByExample.TDSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact988 : ¬(T1Space (sp62)) :=
  propLogic28 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact989 : ¬(TopologyByExample.KCSpace (sp62)) :=
  propLogic28 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact990 : ¬(T2Space (sp62)) :=
  propLogic28 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact991 : TopologyByExample.DSpace (sp62) :=
  propLogic80 _ _ _ Shared03.fact378 Shared03.fact684 («conditional_rule.sum-d-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact992 : TopologyByExample.WellFilteredSpace (sp62) :=
  propLogic80 _ _ _ Shared03.fact386 Shared03.fact686 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact993 : TopologyByExample.SoberSpace (sp62) :=
  propLogic80 _ _ _ Shared03.fact384 Shared03.fact685 («conditional_rule.sum-sober» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact994 : ¬(AlexandrovDiscrete (sp62)) :=
  propLogic14 _ _ _ Shared03.fact356 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact995 : ¬(TopologyByExample.ScottTopologySpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact382 («conditional_rule.sum-scott» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact996 : ¬(TopologyByExample.BSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact363 («conditional_rule.sum-b-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact997 : ¬(TopologyByExample.CSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact370 («conditional_rule.sum-c-space» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact998 : TopologyByExample.CoreCompactSpace (sp62) :=
  propLogic80 _ _ _ Shared03.fact374 Shared03.fact702 («conditional_rule.sum-core-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact999 : ¬(CompactSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact372 («conditional_rule.sum-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1000 : LocallyCompactSpace (sp62) :=
  propLogic80 _ _ _ Shared03.fact373 Shared03.fact683 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1001 : ¬(PrespectralSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact362 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1002 : TopologyByExample.CoherentSpace (sp62) :=
  propLogic80 _ _ _ Shared03.fact371 Shared01.fact285 («conditional_rule.sum-coherent» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1003 : ¬(TopologicalSpace.NoetherianSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact381 («conditional_rule.sum-noetherian» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1004 : ¬(ZeroDimensionalSpace (sp62)) :=
  propLogic14 _ _ _ Shared03.fact361 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1005 : ¬(Finite (sp62)) :=
  propLogic14 _ _ _ Shared03.fact379 («conditional_rule.sum-finite» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1006 : ¬(Countable (sp62)) :=
  propLogic14 _ _ _ Shared03.fact377 («conditional_rule.sum-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1007 : FirstCountableTopology (sp62) :=
  propLogic80 _ _ _ Shared03.fact380 Shared03.fact715 («conditional_rule.sum-first-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1008 : ¬(SecondCountableTopology (sp62)) :=
  propLogic14 _ _ _ Shared03.fact383 («conditional_rule.sum-second-countable» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1009 : BaireSpace (sp62) :=
  propLogic80 _ _ _ Shared03.fact368 Shared00.fact401 («conditional_rule.sum-baire» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1010 : T0Space (sp62) :=
  propLogic80 _ _ _ Shared03.fact385 Shared03.fact671 («conditional_rule.sum-t0» (X := (TopologyByExample.LongRay)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1011 : TopologyByExample.TDSpace (sp66) :=
  propLogic2 _ _ Shared03.fact369 («conditional_rule.closed-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1012 : ¬(T1Space (sp66)) :=
  have _h2183 : Nonempty TopologyByExample.LongRay := condition237
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1013 : ¬(TopologyByExample.KCSpace (sp66)) :=
  have _h2186 : Nonempty TopologyByExample.LongRay := condition237
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1014 : ¬(T2Space (sp66)) :=
  have _h2189 : Nonempty TopologyByExample.LongRay := condition237
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1015 : TopologyByExample.DSpace (sp66) :=
  propLogic2 _ _ Shared03.fact378 («conditional_rule.closed-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1016 : TopologyByExample.WellFilteredSpace (sp66) :=
  propLogic2 _ _ Shared03.fact386 («conditional_rule.closed-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1017 : TopologyByExample.SoberSpace (sp66) :=
  propLogic2 _ _ Shared03.fact384 («conditional_rule.closed-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1018 : ¬(AlexandrovDiscrete (sp66)) :=
  propLogic24 _ _ Shared03.fact356 («conditional_rule.closed-extension-alexandrov-reflection» (X := (TopologyByExample.LongRay)))
private theorem fact1019 : ¬(TopologyByExample.ScottTopologySpace (sp66)) :=
  propLogic114 _ _ _ Shared03.fact382 («conditional_rule.closed-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1020 : ¬(TopologyByExample.BSpace (sp66)) :=
  propLogic12 _ _ Shared03.fact363 («conditional_rule.closed-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1021 : ¬(TopologyByExample.CSpace (sp66)) :=
  propLogic12 _ _ Shared03.fact370 («conditional_rule.closed-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1022 : TopologyByExample.CoreCompactSpace (sp66) :=
  propLogic2 _ _ Shared03.fact374 («conditional_rule.closed-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1023 : ¬(CompactSpace (sp66)) :=
  propLogic12 _ _ Shared03.fact372 («conditional_rule.closed-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1024 : LocallyCompactSpace (sp66) :=
  propLogic2 _ _ Shared03.fact373 («conditional_rule.closed-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1025 : ¬(PrespectralSpace (sp66)) :=
  propLogic12 _ _ Shared03.fact362 («conditional_rule.closed-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1026 : TopologyByExample.CoherentSpace (sp66) :=
  propLogic2 _ _ Shared03.fact371 («conditional_rule.closed-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1027 : ¬(TopologicalSpace.NoetherianSpace (sp66)) :=
  propLogic12 _ _ Shared03.fact381 («conditional_rule.closed-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1028 : ¬(ZeroDimensionalSpace (sp66)) :=
  have _h2218 : Nonempty TopologyByExample.LongRay := condition237
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1029 : ¬(Finite (sp66)) :=
  propLogic12 _ _ Shared03.fact379 («conditional_rule.closed-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1030 : ¬(Countable (sp66)) :=
  propLogic12 _ _ Shared03.fact377 («conditional_rule.closed-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1031 : FirstCountableTopology (sp66) :=
  propLogic2 _ _ Shared03.fact380 («conditional_rule.closed-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1032 : ¬(SecondCountableTopology (sp66)) :=
  propLogic12 _ _ Shared03.fact383 («conditional_rule.closed-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1033 : BaireSpace (sp66) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1034 : T0Space (sp66) :=
  propLogic2 _ _ Shared03.fact385 («conditional_rule.closed-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1035 : TopologyByExample.TDSpace (sp67) :=
  propLogic20 _ _ Shared03.fact369 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.LongRay)))
private theorem fact1036 : ¬(T1Space (sp67)) :=
  have _h2235 : Nonempty TopologyByExample.LongRay := condition237
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.LongRay)))
private theorem fact1037 : ¬(TopologyByExample.KCSpace (sp67)) :=
  have _h2238 : Nonempty TopologyByExample.LongRay := condition237
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.LongRay)))
private theorem fact1038 : ¬(T2Space (sp67)) :=
  have _h2241 : Nonempty TopologyByExample.LongRay := condition237
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.LongRay)))
private theorem fact1039 : TopologyByExample.DSpace (sp67) :=
  propLogic20 _ _ Shared03.fact378 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.LongRay)))
private theorem fact1040 : TopologyByExample.WellFilteredSpace (sp67) :=
  propLogic20 _ _ Shared03.fact386 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.LongRay)))
private theorem fact1041 : TopologyByExample.SoberSpace (sp67) :=
  propLogic20 _ _ Shared03.fact384 («conditional_rule.open-extension-sober» (X := (TopologyByExample.LongRay)))
private theorem fact1042 : ¬(AlexandrovDiscrete (sp67)) :=
  propLogic17 _ _ Shared03.fact356 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.LongRay)))
private theorem fact1043 : ¬(TopologyByExample.ScottTopologySpace (sp67)) :=
  propLogic17 _ _ Shared03.fact382 («conditional_rule.open-extension-scott» (X := (TopologyByExample.LongRay)))
private theorem fact1044 : ¬(TopologyByExample.BSpace (sp67)) :=
  propLogic17 _ _ Shared03.fact363 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.LongRay)))
private theorem fact1045 : ¬(TopologyByExample.CSpace (sp67)) :=
  propLogic17 _ _ Shared03.fact370 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.LongRay)))
private theorem fact1046 : TopologyByExample.CoreCompactSpace (sp67) :=
  propLogic20 _ _ Shared03.fact374 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1047 : CompactSpace (sp67) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1048 : LocallyCompactSpace (sp67) :=
  propLogic20 _ _ Shared03.fact373 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.LongRay)))
private theorem fact1049 : ¬(PrespectralSpace (sp67)) :=
  propLogic17 _ _ Shared03.fact362 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.LongRay)))
private theorem fact1050 : TopologyByExample.CoherentSpace (sp67) :=
  propLogic20 _ _ Shared03.fact371 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.LongRay)))
private theorem fact1051 : ¬(TopologicalSpace.NoetherianSpace (sp67)) :=
  propLogic17 _ _ Shared03.fact381 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.LongRay)))
private theorem fact1052 : ¬(ZeroDimensionalSpace (sp67)) :=
  have _h2270 : Nonempty TopologyByExample.LongRay := condition237
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.LongRay)))
private theorem fact1053 : ¬(Finite (sp67)) :=
  propLogic17 _ _ Shared03.fact379 («conditional_rule.open-extension-finite» (X := (TopologyByExample.LongRay)))
private theorem fact1054 : ¬(Countable (sp67)) :=
  propLogic17 _ _ Shared03.fact377 («conditional_rule.open-extension-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1055 : FirstCountableTopology (sp67) :=
  propLogic20 _ _ Shared03.fact380 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1056 : ¬(SecondCountableTopology (sp67)) :=
  propLogic17 _ _ Shared03.fact383 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.LongRay)))
private theorem fact1057 : BaireSpace (sp67) :=
  propLogic20 _ _ Shared03.fact368 («conditional_rule.open-extension-baire» (X := (TopologyByExample.LongRay)))
private theorem fact1058 : T0Space (sp67) :=
  propLogic20 _ _ Shared03.fact385 («conditional_rule.open-extension-t0» (X := (TopologyByExample.LongRay)))
private theorem fact1059 : TopologyByExample.TDSpace (sp26) :=
  propLogic19 _ _ _ Shared03.fact309 Shared03.fact973 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1060 : ¬(T1Space (sp26)) :=
  propLogic15 _ _ _ Shared03.fact976 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1061 : ¬(TopologyByExample.KCSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact964 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1062 : ¬(T2Space (sp26)) :=
  propLogic15 _ _ _ Shared03.fact977 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1063 : ¬(TopologyByExample.DSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact960 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1064 : ¬(TopologyByExample.WellFilteredSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact978 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1065 : ¬(TopologyByExample.SoberSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact971 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1066 : ¬(AlexandrovDiscrete (sp26)) :=
  propLogic22 _ _ _ Shared03.fact282 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1067 : ¬(TopologyByExample.ScottTopologySpace (sp26)) :=
  propLogic22 _ _ _ Shared03.fact310 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1068 : ¬(TopologyByExample.BSpace (sp26)) :=
  propLogic22 _ _ _ Shared03.fact288 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1069 : ¬(TopologyByExample.CSpace (sp26)) :=
  propLogic22 _ _ _ Shared03.fact287 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1070 : ¬(TopologyByExample.CoreCompactSpace (sp26)) :=
  propLogic22 _ _ _ Shared03.fact299 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1071 : ¬(CompactSpace (sp26)) :=
  propLogic22 _ _ _ Shared03.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1072 : ¬(LocallyCompactSpace (sp26)) :=
  propLogic22 _ _ _ Shared03.fact286 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1073 : ¬(PrespectralSpace (sp26)) :=
  propLogic22 _ _ _ Shared03.fact295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1074 : ¬(TopologyByExample.CoherentSpace (sp26)) :=
  propLogic15 _ _ _ Shared03.fact958 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1075 : ¬(TopologicalSpace.NoetherianSpace (sp26)) :=
  propLogic22 _ _ _ Shared03.fact308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1076 : ¬(ZeroDimensionalSpace (sp26)) :=
  propLogic22 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1077 : ¬(Finite (sp26)) :=
  propLogic22 _ _ _ Shared03.fact305 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1078 : ¬(Countable (sp26)) :=
  propLogic22 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1079 : FirstCountableTopology (sp26) :=
  propLogic19 _ _ _ Shared03.fact307 Shared03.fact963 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1080 : SecondCountableTopology (sp26) :=
  propLogic19 _ _ _ Shared03.fact306 Shared03.fact967 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1081 : BaireSpace (sp26) :=
  propLogic19 _ _ _ Shared03.fact289 Shared03.fact957 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1082 : T0Space (sp26) :=
  propLogic19 _ _ _ Shared03.fact311 Shared03.fact974 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))
private theorem fact1083 : ¬(TopologyByExample.TDSpace (sp34)) :=
  propLogic15 _ _ _ Shared00.fact1027 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1084 : ¬(T1Space (sp34)) :=
  propLogic15 _ _ _ Shared00.fact1029 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1085 : ¬(TopologyByExample.KCSpace (sp34)) :=
  propLogic15 _ _ _ Shared00.fact1019 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1086 : ¬(T2Space (sp34)) :=
  propLogic15 _ _ _ Shared00.fact1030 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1087 : TopologyByExample.DSpace (sp34) :=
  propLogic19 _ _ _ Shared03.fact303 Shared00.fact1014 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1088 : TopologyByExample.WellFilteredSpace (sp34) :=
  propLogic19 _ _ _ Shared03.fact312 Shared00.fact1032 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1089 : TopologyByExample.SoberSpace (sp34) :=
  propLogic19 _ _ _ Shared03.fact298 Shared00.fact1026 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1090 : ¬(AlexandrovDiscrete (sp34)) :=
  propLogic22 _ _ _ Shared03.fact282 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1091 : ¬(TopologyByExample.ScottTopologySpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact310 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1092 : ¬(TopologyByExample.BSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact288 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1093 : ¬(TopologyByExample.CSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact287 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1094 : ¬(TopologyByExample.CoreCompactSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact299 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1095 : ¬(CompactSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1096 : ¬(LocallyCompactSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact286 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1097 : ¬(PrespectralSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1098 : ¬(TopologyByExample.CoherentSpace (sp34)) :=
  propLogic15 _ _ _ Shared00.fact1009 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1099 : ¬(TopologicalSpace.NoetherianSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1100 : ¬(ZeroDimensionalSpace (sp34)) :=
  propLogic22 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1101 : ¬(Finite (sp34)) :=
  propLogic22 _ _ _ Shared03.fact305 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1102 : ¬(Countable (sp34)) :=
  propLogic22 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1103 : FirstCountableTopology (sp34) :=
  propLogic19 _ _ _ Shared03.fact307 Shared00.fact1018 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1104 : SecondCountableTopology (sp34) :=
  propLogic19 _ _ _ Shared03.fact306 Shared00.fact1024 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1105 : BaireSpace (sp34) :=
  propLogic19 _ _ _ Shared03.fact289 Shared00.fact1005 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1106 : T0Space (sp34) :=
  propLogic19 _ _ _ Shared03.fact311 Shared00.fact1028 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))
private theorem fact1107 : TopologyByExample.TDSpace (sp7) :=
  propLogic20 _ _ fact1059 («conditional_rule.open-extension-t-d» (X := (sp26)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1108 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := by
  have h2385 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := inferInstance
  exact h2385
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1109 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := by
  have h2386 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1108
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h2386
  have h2387 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  let : Nonempty TopologyByExample.CantorTwoOriginsSpace := h2387
  have h2384 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := inferInstance
  exact h2384
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1110 : Nonempty (sp26) := by
  have h2388 : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := condition1109
  let : Nonempty ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)) := h2388
  have h2383 : Nonempty (sp26) := inferInstance
  exact h2383
private theorem fact1111 : ¬(T1Space (sp7)) :=
  have _h2389 : Nonempty (sp26) := condition1110
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp26)))
private theorem fact1112 : ¬(TopologyByExample.KCSpace (sp7)) :=
  have _h2392 : Nonempty (sp26) := condition1110
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp26)))
private theorem fact1113 : ¬(T2Space (sp7)) :=
  have _h2395 : Nonempty (sp26) := condition1110
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp26)))
private theorem fact1114 : ¬(TopologyByExample.DSpace (sp7)) :=
  propLogic17 _ _ fact1063 («conditional_rule.open-extension-d-space» (X := (sp26)))
private theorem fact1115 : ¬(TopologyByExample.WellFilteredSpace (sp7)) :=
  propLogic17 _ _ fact1064 («conditional_rule.open-extension-well-filtered» (X := (sp26)))
private theorem fact1116 : ¬(TopologyByExample.SoberSpace (sp7)) :=
  propLogic17 _ _ fact1065 («conditional_rule.open-extension-sober» (X := (sp26)))
private theorem fact1117 : ¬(AlexandrovDiscrete (sp7)) :=
  propLogic17 _ _ fact1066 («conditional_rule.open-extension-alexandrov» (X := (sp26)))
private theorem fact1118 : ¬(TopologyByExample.ScottTopologySpace (sp7)) :=
  propLogic17 _ _ fact1067 («conditional_rule.open-extension-scott» (X := (sp26)))
private theorem fact1119 : ¬(TopologyByExample.BSpace (sp7)) :=
  propLogic17 _ _ fact1068 («conditional_rule.open-extension-b-space» (X := (sp26)))
private theorem fact1120 : ¬(TopologyByExample.CSpace (sp7)) :=
  propLogic17 _ _ fact1069 («conditional_rule.open-extension-c-space» (X := (sp26)))
private theorem fact1121 : ¬(TopologyByExample.CoreCompactSpace (sp7)) :=
  propLogic17 _ _ fact1070 («conditional_rule.open-extension-core-compact» (X := (sp26)))
private theorem fact1122 : CompactSpace (sp7) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp26)))
private theorem fact1123 : ¬(LocallyCompactSpace (sp7)) :=
  propLogic17 _ _ fact1072 («conditional_rule.open-extension-locally-compact» (X := (sp26)))
private theorem fact1124 : ¬(PrespectralSpace (sp7)) :=
  propLogic17 _ _ fact1073 («conditional_rule.open-extension-compact-open-basis» (X := (sp26)))
private theorem fact1125 : ¬(TopologyByExample.CoherentSpace (sp7)) :=
  propLogic17 _ _ fact1074 («conditional_rule.open-extension-coherent» (X := (sp26)))
private theorem fact1126 : ¬(TopologicalSpace.NoetherianSpace (sp7)) :=
  propLogic17 _ _ fact1075 («conditional_rule.open-extension-noetherian» (X := (sp26)))
private theorem fact1127 : ¬(ZeroDimensionalSpace (sp7)) :=
  have _h2424 : Nonempty (sp26) := condition1110
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp26)))
private theorem fact1128 : ¬(Finite (sp7)) :=
  propLogic17 _ _ fact1077 («conditional_rule.open-extension-finite» (X := (sp26)))
private theorem fact1129 : ¬(Countable (sp7)) :=
  propLogic17 _ _ fact1078 («conditional_rule.open-extension-countable» (X := (sp26)))
private theorem fact1130 : FirstCountableTopology (sp7) :=
  propLogic20 _ _ fact1079 («conditional_rule.open-extension-first-countable» (X := (sp26)))
private theorem fact1131 : SecondCountableTopology (sp7) :=
  propLogic20 _ _ fact1080 («conditional_rule.open-extension-second-countable» (X := (sp26)))
private theorem fact1132 : BaireSpace (sp7) :=
  propLogic20 _ _ fact1081 («conditional_rule.open-extension-baire» (X := (sp26)))
private theorem fact1133 : T0Space (sp7) :=
  propLogic20 _ _ fact1082 («conditional_rule.open-extension-t0» (X := (sp26)))
private theorem fact1134 : ¬(TopologyByExample.TDSpace (sp13)) :=
  propLogic17 _ _ fact1083 («conditional_rule.open-extension-t-d» (X := (sp34)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1135 : Nonempty TopologyByExample.Telophase := by
  have h2443 : Nonempty TopologyByExample.Telophase := inferInstance
  exact h2443
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1136 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := by
  have h2444 : Nonempty TopologyByExample.Telophase := condition1135
  let : Nonempty TopologyByExample.Telophase := h2444
  have h2445 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  let : Nonempty TopologyByExample.NatTopScottSpace := h2445
  have h2442 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := inferInstance
  exact h2442
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1137 : Nonempty (sp34) := by
  have h2446 : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := condition1136
  let : Nonempty ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)) := h2446
  have h2441 : Nonempty (sp34) := inferInstance
  exact h2441
private theorem fact1138 : ¬(T1Space (sp13)) :=
  have _h2447 : Nonempty (sp34) := condition1137
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp34)))
private theorem fact1139 : ¬(TopologyByExample.KCSpace (sp13)) :=
  have _h2450 : Nonempty (sp34) := condition1137
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp34)))
private theorem fact1140 : ¬(T2Space (sp13)) :=
  have _h2453 : Nonempty (sp34) := condition1137
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp34)))
private theorem fact1141 : TopologyByExample.DSpace (sp13) :=
  propLogic20 _ _ fact1087 («conditional_rule.open-extension-d-space» (X := (sp34)))
private theorem fact1142 : TopologyByExample.WellFilteredSpace (sp13) :=
  propLogic20 _ _ fact1088 («conditional_rule.open-extension-well-filtered» (X := (sp34)))
private theorem fact1143 : TopologyByExample.SoberSpace (sp13) :=
  propLogic20 _ _ fact1089 («conditional_rule.open-extension-sober» (X := (sp34)))
private theorem fact1144 : ¬(AlexandrovDiscrete (sp13)) :=
  propLogic17 _ _ fact1090 («conditional_rule.open-extension-alexandrov» (X := (sp34)))
private theorem fact1145 : ¬(TopologyByExample.ScottTopologySpace (sp13)) :=
  propLogic17 _ _ fact1091 («conditional_rule.open-extension-scott» (X := (sp34)))
private theorem fact1146 : ¬(TopologyByExample.BSpace (sp13)) :=
  propLogic17 _ _ fact1092 («conditional_rule.open-extension-b-space» (X := (sp34)))
private theorem fact1147 : ¬(TopologyByExample.CSpace (sp13)) :=
  propLogic17 _ _ fact1093 («conditional_rule.open-extension-c-space» (X := (sp34)))
private theorem fact1148 : ¬(TopologyByExample.CoreCompactSpace (sp13)) :=
  propLogic17 _ _ fact1094 («conditional_rule.open-extension-core-compact» (X := (sp34)))
private theorem fact1149 : CompactSpace (sp13) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp34)))
private theorem fact1150 : ¬(LocallyCompactSpace (sp13)) :=
  propLogic17 _ _ fact1096 («conditional_rule.open-extension-locally-compact» (X := (sp34)))
private theorem fact1151 : ¬(PrespectralSpace (sp13)) :=
  propLogic17 _ _ fact1097 («conditional_rule.open-extension-compact-open-basis» (X := (sp34)))
private theorem fact1152 : ¬(TopologyByExample.CoherentSpace (sp13)) :=
  propLogic17 _ _ fact1098 («conditional_rule.open-extension-coherent» (X := (sp34)))
private theorem fact1153 : ¬(TopologicalSpace.NoetherianSpace (sp13)) :=
  propLogic17 _ _ fact1099 («conditional_rule.open-extension-noetherian» (X := (sp34)))
private theorem fact1154 : ¬(ZeroDimensionalSpace (sp13)) :=
  have _h2482 : Nonempty (sp34) := condition1137
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp34)))
private theorem fact1155 : ¬(Finite (sp13)) :=
  propLogic17 _ _ fact1101 («conditional_rule.open-extension-finite» (X := (sp34)))
private theorem fact1156 : ¬(Countable (sp13)) :=
  propLogic17 _ _ fact1102 («conditional_rule.open-extension-countable» (X := (sp34)))
private theorem fact1157 : FirstCountableTopology (sp13) :=
  propLogic20 _ _ fact1103 («conditional_rule.open-extension-first-countable» (X := (sp34)))
private theorem fact1158 : SecondCountableTopology (sp13) :=
  propLogic20 _ _ fact1104 («conditional_rule.open-extension-second-countable» (X := (sp34)))
private theorem fact1159 : BaireSpace (sp13) :=
  propLogic20 _ _ fact1105 («conditional_rule.open-extension-baire» (X := (sp34)))
private theorem fact1160 : T0Space (sp13) :=
  propLogic20 _ _ fact1106 («conditional_rule.open-extension-t0» (X := (sp34)))
private theorem fact1161 : TopologyByExample.TDSpace (sp28) :=
  propLogic20 _ _ Shared01.fact1310 («conditional_rule.closed-extension-t-d» (X := (sp53)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1162 : Nonempty (sp53) := by
  have h2500 : Nonempty (sp72) := condition24
  let : Nonempty (sp72) := h2500
  have h2501 : Nonempty TopologyByExample.NatUpperSpace := condition25
  let : Nonempty TopologyByExample.NatUpperSpace := h2501
  have h2499 : Nonempty (sp53) := inferInstance
  exact h2499
private theorem fact1163 : ¬(T1Space (sp28)) :=
  have _h2502 : Nonempty (sp53) := condition1162
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp53)))
private theorem fact1164 : ¬(TopologyByExample.KCSpace (sp28)) :=
  have _h2505 : Nonempty (sp53) := condition1162
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp53)))
private theorem fact1165 : ¬(T2Space (sp28)) :=
  have _h2508 : Nonempty (sp53) := condition1162
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp53)))
private theorem fact1166 : ¬(TopologyByExample.DSpace (sp28)) :=
  propLogic17 _ _ Shared01.fact1304 («conditional_rule.closed-extension-d-space» (X := (sp53)))
private theorem fact1167 : ¬(TopologyByExample.WellFilteredSpace (sp28)) :=
  propLogic17 _ _ fact30 («conditional_rule.closed-extension-well-filtered» (X := (sp53)))
private theorem fact1168 : ¬(TopologyByExample.SoberSpace (sp28)) :=
  propLogic17 _ _ fact32 («conditional_rule.closed-extension-sober» (X := (sp53)))
private theorem fact1169 : ¬(AlexandrovDiscrete (sp28)) :=
  propLogic16 _ _ fact262 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp53)))
private theorem fact1170 : ¬(TopologyByExample.ScottTopologySpace (sp28)) :=
  propLogic26 _ _ _ fact263 («conditional_rule.closed-extension-scott» (X := (sp53)))
private theorem fact1171 : ¬(TopologyByExample.BSpace (sp28)) :=
  propLogic17 _ _ fact264 («conditional_rule.closed-extension-b-space» (X := (sp53)))
private theorem fact1172 : ¬(TopologyByExample.CSpace (sp28)) :=
  propLogic17 _ _ fact265 («conditional_rule.closed-extension-c-space» (X := (sp53)))
private theorem fact1173 : TopologyByExample.CoreCompactSpace (sp28) :=
  propLogic20 _ _ Shared01.fact1302 («conditional_rule.closed-extension-core-compact» (X := (sp53)))
private theorem fact1174 : ¬(CompactSpace (sp28)) :=
  propLogic17 _ _ fact52 («conditional_rule.closed-extension-compact» (X := (sp53)))
private theorem fact1175 : LocallyCompactSpace (sp28) :=
  propLogic20 _ _ fact56 («conditional_rule.closed-extension-locally-compact» (X := (sp53)))
private theorem fact1176 : ¬(PrespectralSpace (sp28)) :=
  propLogic17 _ _ fact266 («conditional_rule.closed-extension-compact-open-basis» (X := (sp53)))
private theorem fact1177 : ¬(TopologyByExample.CoherentSpace (sp28)) :=
  propLogic17 _ _ fact59 («conditional_rule.closed-extension-coherent» (X := (sp53)))
private theorem fact1178 : ¬(TopologicalSpace.NoetherianSpace (sp28)) :=
  propLogic17 _ _ fact267 («conditional_rule.closed-extension-noetherian» (X := (sp53)))
private theorem fact1179 : ¬(ZeroDimensionalSpace (sp28)) :=
  have _h2537 : Nonempty (sp53) := condition1162
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp53)))
private theorem fact1180 : ¬(Finite (sp28)) :=
  propLogic17 _ _ fact269 («conditional_rule.closed-extension-finite» (X := (sp53)))
private theorem fact1181 : ¬(Countable (sp28)) :=
  propLogic17 _ _ fact270 («conditional_rule.closed-extension-countable» (X := (sp53)))
private theorem fact1182 : FirstCountableTopology (sp28) :=
  propLogic20 _ _ fact272 («conditional_rule.closed-extension-first-countable» (X := (sp53)))
private theorem fact1183 : SecondCountableTopology (sp28) :=
  propLogic20 _ _ fact274 («conditional_rule.closed-extension-second-countable» (X := (sp53)))
private theorem fact1184 : BaireSpace (sp28) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp53)))
private theorem fact1185 : T0Space (sp28) :=
  propLogic20 _ _ Shared01.fact1314 («conditional_rule.closed-extension-t0» (X := (sp53)))
private theorem fact1186 : ¬(TopologyByExample.TDSpace (sp10)) :=
  propLogic17 _ _ fact275 («conditional_rule.closed-extension-t-d» (X := (sp32)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1187 : Nonempty (sp32) := by
  have h2555 : Nonempty (sp72) := condition24
  let : Nonempty (sp72) := h2555
  have h2554 : Nonempty (sp32) := inferInstance
  exact h2554
private theorem fact1188 : ¬(T1Space (sp10)) :=
  have _h2556 : Nonempty (sp32) := condition1187
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp32)))
private theorem fact1189 : ¬(TopologyByExample.KCSpace (sp10)) :=
  have _h2559 : Nonempty (sp32) := condition1187
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp32)))
private theorem fact1190 : ¬(T2Space (sp10)) :=
  have _h2562 : Nonempty (sp32) := condition1187
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp32)))
private theorem fact1191 : TopologyByExample.DSpace (sp10) :=
  propLogic20 _ _ fact279 («conditional_rule.closed-extension-d-space» (X := (sp32)))
private theorem fact1192 : ¬(TopologyByExample.WellFilteredSpace (sp10)) :=
  propLogic17 _ _ fact280 («conditional_rule.closed-extension-well-filtered» (X := (sp32)))
private theorem fact1193 : ¬(TopologyByExample.SoberSpace (sp10)) :=
  propLogic17 _ _ fact281 («conditional_rule.closed-extension-sober» (X := (sp32)))
private theorem fact1194 : ¬(AlexandrovDiscrete (sp10)) :=
  propLogic16 _ _ fact282 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp32)))
private theorem fact1195 : ¬(TopologyByExample.ScottTopologySpace (sp10)) :=
  propLogic26 _ _ _ fact283 («conditional_rule.closed-extension-scott» (X := (sp32)))
private theorem fact1196 : ¬(TopologyByExample.BSpace (sp10)) :=
  propLogic17 _ _ fact284 («conditional_rule.closed-extension-b-space» (X := (sp32)))
private theorem fact1197 : ¬(TopologyByExample.CSpace (sp10)) :=
  propLogic17 _ _ fact285 («conditional_rule.closed-extension-c-space» (X := (sp32)))
private theorem fact1198 : TopologyByExample.CoreCompactSpace (sp10) :=
  propLogic20 _ _ fact286 («conditional_rule.closed-extension-core-compact» (X := (sp32)))
private theorem fact1199 : ¬(CompactSpace (sp10)) :=
  propLogic17 _ _ fact287 («conditional_rule.closed-extension-compact» (X := (sp32)))
private theorem fact1200 : LocallyCompactSpace (sp10) :=
  propLogic20 _ _ fact288 («conditional_rule.closed-extension-locally-compact» (X := (sp32)))
private theorem fact1201 : ¬(PrespectralSpace (sp10)) :=
  propLogic17 _ _ fact289 («conditional_rule.closed-extension-compact-open-basis» (X := (sp32)))
private theorem fact1202 : ¬(TopologyByExample.CoherentSpace (sp10)) :=
  propLogic17 _ _ fact290 («conditional_rule.closed-extension-coherent» (X := (sp32)))
private theorem fact1203 : ¬(TopologicalSpace.NoetherianSpace (sp10)) :=
  propLogic17 _ _ fact291 («conditional_rule.closed-extension-noetherian» (X := (sp32)))
private theorem fact1204 : ¬(ZeroDimensionalSpace (sp10)) :=
  have _h2591 : Nonempty (sp32) := condition1187
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp32)))
private theorem fact1205 : ¬(Finite (sp10)) :=
  propLogic17 _ _ fact293 («conditional_rule.closed-extension-finite» (X := (sp32)))
private theorem fact1206 : ¬(Countable (sp10)) :=
  propLogic17 _ _ fact294 («conditional_rule.closed-extension-countable» (X := (sp32)))
private theorem fact1207 : FirstCountableTopology (sp10) :=
  propLogic20 _ _ fact295 («conditional_rule.closed-extension-first-countable» (X := (sp32)))
private theorem fact1208 : SecondCountableTopology (sp10) :=
  propLogic20 _ _ fact296 («conditional_rule.closed-extension-second-countable» (X := (sp32)))
private theorem fact1209 : BaireSpace (sp10) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp32)))
private theorem fact1210 : T0Space (sp10) :=
  propLogic20 _ _ fact298 («conditional_rule.closed-extension-t0» (X := (sp32)))
private theorem fact1211 : ¬(TopologyByExample.TDSpace (sp51)) :=
  have _h2606 : Nonempty (sp72) := condition24
  have _h2607 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic28 _ _ _ Shared03.fact672 («conditional_rule.product-t-d» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1212 : ¬(T1Space (sp51)) :=
  have _h2610 : Nonempty (sp72) := condition24
  have _h2611 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic28 _ _ _ Shared03.fact1002 («conditional_rule.product-t1» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1213 : ¬(TopologyByExample.KCSpace (sp51)) :=
  have _h2614 : Nonempty (sp72) := condition24
  have _h2615 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic62 _ _ _ Shared00.fact351 («conditional_rule.product-kc-space-factors» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1214 : ¬(T2Space (sp51)) :=
  have _h2618 : Nonempty (sp72) := condition24
  have _h2619 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic14 _ _ _ Shared00.fact355 («conditional_rule.product-t2» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1215 : TopologyByExample.DSpace (sp51) :=
  propLogic18 _ _ _ Shared02.fact1408 Shared03.fact684 (fun _ _ ↦ «conditional_rule.product-d-space.forward» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1216 : TopologyByExample.WellFilteredSpace (sp51) :=
  propLogic18 _ _ _ Shared00.fact356 Shared03.fact686 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1217 : TopologyByExample.SoberSpace (sp51) :=
  propLogic18 _ _ _ Shared00.fact353 Shared03.fact685 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1218 : ¬(AlexandrovDiscrete (sp51)) :=
  have _h2628 : Nonempty (sp72) := condition24
  have _h2629 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic14 _ _ _ Shared00.fact332 («conditional_rule.product-alexandrov» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1219 : ¬(TopologyByExample.ScottTopologySpace (sp51)) :=
  have _h2632 : Nonempty (sp72) := condition24
  have _h2633 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic31 _ _ _ _ _ Shared00.fact352 («conditional_rule.product-scott-transfers» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1220 : ¬(TopologyByExample.BSpace (sp51)) :=
  have _h2636 : Nonempty (sp72) := condition24
  have _h2637 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic14 _ _ _ Shared00.fact331 («conditional_rule.product-b-space» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1221 : ¬(TopologyByExample.CSpace (sp51)) :=
  have _h2640 : Nonempty (sp72) := condition24
  have _h2641 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic14 _ _ _ Shared00.fact337 («conditional_rule.product-c-space» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1222 : TopologyByExample.CoreCompactSpace (sp51) :=
  propLogic18 _ _ _ Shared02.fact1398 Shared03.fact702 (fun _ _ ↦ «conditional_rule.product-core-compact.forward» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1223 : ¬(CompactSpace (sp51)) :=
  have _h2646 : Nonempty (sp72) := condition24
  have _h2647 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic14 _ _ _ Shared02.fact1391 («conditional_rule.product-compact» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1224 : LocallyCompactSpace (sp51) :=
  propLogic18 _ _ _ Shared02.fact1397 Shared03.fact683 (fun _ _ ↦ «conditional_rule.product-locally-compact» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1225 : ¬(PrespectralSpace (sp51)) :=
  have _h2652 : Nonempty (sp72) := condition24
  have _h2653 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic14 _ _ _ Shared02.fact1394 («conditional_rule.product-compact-open-basis» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1226 : ¬(TopologyByExample.CoherentSpace (sp51)) :=
  have _h2656 : Nonempty (sp72) := condition24
  have _h2657 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic61 _ _ _ _ _ Shared02.fact1386 («conditional_rule.product-coherent-transfers» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1227 : ¬(TopologicalSpace.NoetherianSpace (sp51)) :=
  have _h2660 : Nonempty (sp72) := condition24
  have _h2661 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic14 _ _ _ Shared02.fact1415 («conditional_rule.product-noetherian» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1228 : ¬(ZeroDimensionalSpace (sp51)) :=
  have _h2664 : Nonempty (sp72) := condition24
  have _h2665 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic14 _ _ _ Shared00.fact357 («conditional_rule.product-zero-dimensional» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1229 : ¬(Finite (sp51)) :=
  have _h2668 : Nonempty (sp72) := condition24
  have _h2669 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic14 _ _ _ Shared00.fact350 («conditional_rule.product-finite» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1230 : ¬(Countable (sp51)) :=
  have _h2672 : Nonempty (sp72) := condition24
  have _h2673 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic14 _ _ _ Shared02.fact1404 («conditional_rule.product-countable» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1231 : FirstCountableTopology (sp51) :=
  propLogic18 _ _ _ fact271 Shared03.fact715 (fun _ _ ↦ «conditional_rule.product-first-countable» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1232 : SecondCountableTopology (sp51) :=
  propLogic18 _ _ _ fact273 Shared03.fact714 (fun _ _ ↦ «conditional_rule.product-second-countable» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1233 : BaireSpace (sp51) :=
  have _h2680 : Nonempty (sp72) := condition24
  have _h2681 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  propLogic63 _ _ _ _ _ _ _ Shared00.fact334 Shared03.fact683 Shared03.fact686 («conditional_rule.product-baire-transfers» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1234 : T0Space (sp51) :=
  propLogic18 _ _ _ Shared02.fact1425 Shared03.fact671 (fun _ _ ↦ «conditional_rule.product-t0.forward» (X := (sp72)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1235 : TopologyByExample.TDSpace (sp56) :=
  propLogic2 _ _ Shared01.fact1309 («conditional_rule.closed-extension-t-d» (X := (sp72)))
private theorem fact1236 : ¬(T1Space (sp56)) :=
  have _h2688 : Nonempty (sp72) := condition24
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp72)))
private theorem fact1237 : ¬(TopologyByExample.KCSpace (sp56)) :=
  have _h2691 : Nonempty (sp72) := condition24
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp72)))
private theorem fact1238 : ¬(T2Space (sp56)) :=
  have _h2694 : Nonempty (sp72) := condition24
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp72)))
private theorem fact1239 : TopologyByExample.DSpace (sp56) :=
  propLogic2 _ _ Shared02.fact1408 («conditional_rule.closed-extension-d-space» (X := (sp72)))
private theorem fact1240 : TopologyByExample.WellFilteredSpace (sp56) :=
  propLogic2 _ _ Shared00.fact356 («conditional_rule.closed-extension-well-filtered» (X := (sp72)))
private theorem fact1241 : TopologyByExample.SoberSpace (sp56) :=
  propLogic2 _ _ Shared00.fact353 («conditional_rule.closed-extension-sober» (X := (sp72)))
private theorem fact1242 : ¬(AlexandrovDiscrete (sp56)) :=
  propLogic24 _ _ Shared00.fact332 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp72)))
private theorem fact1243 : ¬(TopologyByExample.ScottTopologySpace (sp56)) :=
  propLogic114 _ _ _ Shared00.fact352 («conditional_rule.closed-extension-scott» (X := (sp72)))
private theorem fact1244 : ¬(TopologyByExample.BSpace (sp56)) :=
  propLogic12 _ _ Shared00.fact331 («conditional_rule.closed-extension-b-space» (X := (sp72)))
private theorem fact1245 : ¬(TopologyByExample.CSpace (sp56)) :=
  propLogic12 _ _ Shared00.fact337 («conditional_rule.closed-extension-c-space» (X := (sp72)))
private theorem fact1246 : TopologyByExample.CoreCompactSpace (sp56) :=
  propLogic2 _ _ Shared02.fact1398 («conditional_rule.closed-extension-core-compact» (X := (sp72)))
private theorem fact1247 : ¬(CompactSpace (sp56)) :=
  propLogic12 _ _ Shared02.fact1391 («conditional_rule.closed-extension-compact» (X := (sp72)))
private theorem fact1248 : LocallyCompactSpace (sp56) :=
  propLogic2 _ _ Shared02.fact1397 («conditional_rule.closed-extension-locally-compact» (X := (sp72)))
private theorem fact1249 : ¬(PrespectralSpace (sp56)) :=
  propLogic12 _ _ Shared02.fact1394 («conditional_rule.closed-extension-compact-open-basis» (X := (sp72)))
private theorem fact1250 : ¬(TopologyByExample.CoherentSpace (sp56)) :=
  propLogic12 _ _ Shared02.fact1386 («conditional_rule.closed-extension-coherent» (X := (sp72)))
private theorem fact1251 : ¬(TopologicalSpace.NoetherianSpace (sp56)) :=
  propLogic12 _ _ Shared02.fact1415 («conditional_rule.closed-extension-noetherian» (X := (sp72)))
private theorem fact1252 : ¬(ZeroDimensionalSpace (sp56)) :=
  have _h2723 : Nonempty (sp72) := condition24
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp72)))
private theorem fact1253 : ¬(Finite (sp56)) :=
  propLogic12 _ _ Shared00.fact350 («conditional_rule.closed-extension-finite» (X := (sp72)))
private theorem fact1254 : ¬(Countable (sp56)) :=
  propLogic12 _ _ Shared02.fact1404 («conditional_rule.closed-extension-countable» (X := (sp72)))
private theorem fact1255 : FirstCountableTopology (sp56) :=
  propLogic2 _ _ fact271 («conditional_rule.closed-extension-first-countable» (X := (sp72)))
private theorem fact1256 : SecondCountableTopology (sp56) :=
  propLogic2 _ _ fact273 («conditional_rule.closed-extension-second-countable» (X := (sp72)))
private theorem fact1257 : BaireSpace (sp56) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp72)))
private theorem fact1258 : T0Space (sp56) :=
  propLogic2 _ _ Shared02.fact1425 («conditional_rule.closed-extension-t0» (X := (sp72)))
private theorem fact1259 : ¬(TopologyByExample.TDSpace (sp1)) :=
  propLogic17 _ _ fact347 («conditional_rule.closed-extension-t-d» (X := (sp9)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1260 : Nonempty (sp9) := by
  have h2741 : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := condition512
  let : Nonempty ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) := h2741
  have h2740 : Nonempty (sp9) := inferInstance
  exact h2740
private theorem fact1261 : ¬(T1Space (sp1)) :=
  have _h2742 : Nonempty (sp9) := condition1260
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp9)))
private theorem fact1262 : ¬(TopologyByExample.KCSpace (sp1)) :=
  have _h2745 : Nonempty (sp9) := condition1260
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp9)))
private theorem fact1263 : ¬(T2Space (sp1)) :=
  have _h2748 : Nonempty (sp9) := condition1260
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp9)))
private theorem fact1264 : TopologyByExample.DSpace (sp1) :=
  propLogic20 _ _ fact352 («conditional_rule.closed-extension-d-space» (X := (sp9)))
private theorem fact1265 : ¬(TopologyByExample.WellFilteredSpace (sp1)) :=
  propLogic17 _ _ fact353 («conditional_rule.closed-extension-well-filtered» (X := (sp9)))
private theorem fact1266 : ¬(TopologyByExample.SoberSpace (sp1)) :=
  propLogic17 _ _ fact354 («conditional_rule.closed-extension-sober» (X := (sp9)))
private theorem fact1267 : ¬(AlexandrovDiscrete (sp1)) :=
  propLogic16 _ _ fact355 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp9)))
private theorem fact1268 : ¬(TopologyByExample.ScottTopologySpace (sp1)) :=
  propLogic26 _ _ _ fact356 («conditional_rule.closed-extension-scott» (X := (sp9)))
private theorem fact1269 : ¬(TopologyByExample.BSpace (sp1)) :=
  propLogic17 _ _ fact357 («conditional_rule.closed-extension-b-space» (X := (sp9)))
private theorem fact1270 : ¬(TopologyByExample.CSpace (sp1)) :=
  propLogic17 _ _ fact358 («conditional_rule.closed-extension-c-space» (X := (sp9)))
private theorem fact1271 : TopologyByExample.CoreCompactSpace (sp1) :=
  propLogic20 _ _ fact360 («conditional_rule.closed-extension-core-compact» (X := (sp9)))
private theorem fact1272 : ¬(CompactSpace (sp1)) :=
  propLogic17 _ _ fact364 («conditional_rule.closed-extension-compact» (X := (sp9)))
private theorem fact1273 : LocallyCompactSpace (sp1) :=
  propLogic20 _ _ fact366 («conditional_rule.closed-extension-locally-compact» (X := (sp9)))
private theorem fact1274 : PrespectralSpace (sp1) :=
  propLogic20 _ _ fact368 («conditional_rule.closed-extension-compact-open-basis» (X := (sp9)))
private theorem fact1275 : ¬(TopologyByExample.CoherentSpace (sp1)) :=
  propLogic17 _ _ fact370 («conditional_rule.closed-extension-coherent» (X := (sp9)))
private theorem fact1276 : ¬(TopologicalSpace.NoetherianSpace (sp1)) :=
  propLogic17 _ _ fact372 («conditional_rule.closed-extension-noetherian» (X := (sp9)))
private theorem fact1277 : ¬(ZeroDimensionalSpace (sp1)) :=
  have _h2777 : Nonempty (sp9) := condition1260
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp9)))
private theorem fact1278 : ¬(Finite (sp1)) :=
  propLogic17 _ _ fact374 («conditional_rule.closed-extension-finite» (X := (sp9)))
private theorem fact1279 : ¬(Countable (sp1)) :=
  propLogic17 _ _ fact376 («conditional_rule.closed-extension-countable» (X := (sp9)))
private theorem fact1280 : FirstCountableTopology (sp1) :=
  propLogic20 _ _ fact378 («conditional_rule.closed-extension-first-countable» (X := (sp9)))
private theorem fact1281 : SecondCountableTopology (sp1) :=
  propLogic20 _ _ fact380 («conditional_rule.closed-extension-second-countable» (X := (sp9)))
private theorem fact1282 : BaireSpace (sp1) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp9)))
private theorem fact1283 : T0Space (sp1) :=
  propLogic20 _ _ fact383 («conditional_rule.closed-extension-t0» (X := (sp9)))
private theorem fact1284 : TopologyByExample.TDSpace (sp12) :=
  propLogic20 _ _ fact384 («conditional_rule.closed-extension-t-d» (X := (sp35)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1285 : Nonempty (sp35) := by
  have h2795 : Nonempty TopologyByExample.KhalimskyLine := condition361
  let : Nonempty TopologyByExample.KhalimskyLine := h2795
  have h2794 : Nonempty (sp35) := inferInstance
  exact h2794
private theorem fact1286 : ¬(T1Space (sp12)) :=
  have _h2796 : Nonempty (sp35) := condition1285
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp35)))
private theorem fact1287 : ¬(TopologyByExample.KCSpace (sp12)) :=
  have _h2799 : Nonempty (sp35) := condition1285
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp35)))
private theorem fact1288 : ¬(T2Space (sp12)) :=
  have _h2802 : Nonempty (sp35) := condition1285
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp35)))
private theorem fact1289 : TopologyByExample.DSpace (sp12) :=
  propLogic20 _ _ fact388 («conditional_rule.closed-extension-d-space» (X := (sp35)))
private theorem fact1290 : ¬(TopologyByExample.WellFilteredSpace (sp12)) :=
  propLogic17 _ _ fact389 («conditional_rule.closed-extension-well-filtered» (X := (sp35)))
private theorem fact1291 : ¬(TopologyByExample.SoberSpace (sp12)) :=
  propLogic17 _ _ fact390 («conditional_rule.closed-extension-sober» (X := (sp35)))
private theorem fact1292 : ¬(AlexandrovDiscrete (sp12)) :=
  propLogic16 _ _ fact391 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp35)))
private theorem fact1293 : ¬(TopologyByExample.ScottTopologySpace (sp12)) :=
  propLogic26 _ _ _ fact392 («conditional_rule.closed-extension-scott» (X := (sp35)))
private theorem fact1294 : ¬(TopologyByExample.BSpace (sp12)) :=
  propLogic17 _ _ fact393 («conditional_rule.closed-extension-b-space» (X := (sp35)))
private theorem fact1295 : ¬(TopologyByExample.CSpace (sp12)) :=
  propLogic17 _ _ fact394 («conditional_rule.closed-extension-c-space» (X := (sp35)))
private theorem fact1296 : TopologyByExample.CoreCompactSpace (sp12) :=
  propLogic20 _ _ fact395 («conditional_rule.closed-extension-core-compact» (X := (sp35)))
private theorem fact1297 : ¬(CompactSpace (sp12)) :=
  propLogic17 _ _ fact396 («conditional_rule.closed-extension-compact» (X := (sp35)))
private theorem fact1298 : LocallyCompactSpace (sp12) :=
  propLogic20 _ _ fact397 («conditional_rule.closed-extension-locally-compact» (X := (sp35)))
private theorem fact1299 : PrespectralSpace (sp12) :=
  propLogic20 _ _ fact398 («conditional_rule.closed-extension-compact-open-basis» (X := (sp35)))
private theorem fact1300 : ¬(TopologyByExample.CoherentSpace (sp12)) :=
  propLogic17 _ _ fact399 («conditional_rule.closed-extension-coherent» (X := (sp35)))
private theorem fact1301 : ¬(TopologicalSpace.NoetherianSpace (sp12)) :=
  propLogic17 _ _ fact400 («conditional_rule.closed-extension-noetherian» (X := (sp35)))
private theorem fact1302 : ¬(ZeroDimensionalSpace (sp12)) :=
  have _h2831 : Nonempty (sp35) := condition1285
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp35)))
private theorem fact1303 : ¬(Finite (sp12)) :=
  propLogic17 _ _ fact402 («conditional_rule.closed-extension-finite» (X := (sp35)))
private theorem fact1304 : ¬(Countable (sp12)) :=
  propLogic17 _ _ fact403 («conditional_rule.closed-extension-countable» (X := (sp35)))
private theorem fact1305 : FirstCountableTopology (sp12) :=
  propLogic20 _ _ fact404 («conditional_rule.closed-extension-first-countable» (X := (sp35)))
private theorem fact1306 : SecondCountableTopology (sp12) :=
  propLogic20 _ _ fact405 («conditional_rule.closed-extension-second-countable» (X := (sp35)))
private theorem fact1307 : BaireSpace (sp12) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp35)))
private theorem fact1308 : T0Space (sp12) :=
  propLogic20 _ _ fact407 («conditional_rule.closed-extension-t0» (X := (sp35)))
private theorem fact1309 : ¬(TopologyByExample.TDSpace (sp25)) :=
  propLogic90 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1310 : ¬(T1Space (sp25)) :=
  propLogic90 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1311 : ¬(TopologyByExample.KCSpace (sp25)) :=
  propLogic90 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1312 : ¬(T2Space (sp25)) :=
  propLogic90 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1313 : TopologyByExample.DSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact684 fact351 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1314 : TopologyByExample.WellFilteredSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact349 Shared03.fact955 (fun _ _ ↦ «conditional_rule.product-well-filtered» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1315 : TopologyByExample.WellFilteredSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact686 fact1314 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1316 : TopologyByExample.SoberSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact343 Shared03.fact954 (fun _ _ ↦ «conditional_rule.product-sober.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1317 : TopologyByExample.SoberSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact685 fact1316 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1318 : ¬(AlexandrovDiscrete (sp25)) :=
  propLogic90 _ _ _ Shared03.fact673 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1319 : ¬(TopologyByExample.ScottTopologySpace (sp52)) :=
  have _h2867 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h2868 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic73 _ _ _ _ _ Shared03.fact782 («conditional_rule.product-scott-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1320 : ¬(TopologyByExample.ScottTopologySpace (sp25)) :=
  propLogic81 _ _ _ fact1319 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1321 : ¬(TopologyByExample.BSpace (sp52)) :=
  have _h2873 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h2874 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact747 («conditional_rule.product-b-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1322 : ¬(TopologyByExample.BSpace (sp25)) :=
  propLogic81 _ _ _ fact1321 («conditional_rule.sum-b-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1323 : ¬(TopologyByExample.CSpace (sp52)) :=
  have _h2879 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h2880 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact746 («conditional_rule.product-c-space» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1324 : ¬(TopologyByExample.CSpace (sp25)) :=
  propLogic81 _ _ _ fact1323 («conditional_rule.sum-c-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1325 : TopologyByExample.CoreCompactSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact702 fact359 («conditional_rule.sum-core-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1326 : ¬(CompactSpace (sp25)) :=
  propLogic81 _ _ _ fact363 («conditional_rule.sum-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1327 : LocallyCompactSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact683 fact365 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1328 : PrespectralSpace (sp25) :=
  propLogic82 _ _ _ Shared03.fact698 fact367 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1329 : ¬(TopologyByExample.CoherentSpace (sp25)) :=
  propLogic81 _ _ _ fact369 («conditional_rule.sum-coherent» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1330 : ¬(TopologicalSpace.NoetherianSpace (sp25)) :=
  propLogic81 _ _ _ fact371 («conditional_rule.sum-noetherian» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1331 : ¬(ZeroDimensionalSpace (sp25)) :=
  propLogic90 _ _ _ Shared03.fact1008 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1332 : ¬(Finite (sp25)) :=
  propLogic90 _ _ _ Shared03.fact990 («conditional_rule.sum-finite» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1333 : ¬(Countable (sp25)) :=
  propLogic81 _ _ _ fact375 («conditional_rule.sum-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1334 : FirstCountableTopology (sp25) :=
  propLogic82 _ _ _ Shared03.fact715 fact377 («conditional_rule.sum-first-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1335 : SecondCountableTopology (sp25) :=
  propLogic82 _ _ _ Shared03.fact714 fact379 («conditional_rule.sum-second-countable» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1336 : BaireSpace (sp52) :=
  have _h2907 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h2908 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic67 _ _ _ _ _ _ _ Shared03.fact317 Shared03.fact150 Shared03.fact955 («conditional_rule.product-baire-transfers» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1337 : BaireSpace (sp25) :=
  propLogic82 _ _ _ Shared00.fact401 fact1336 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1338 : T0Space (sp25) :=
  propLogic82 _ _ _ Shared03.fact671 fact382 («conditional_rule.sum-t0» (X := (TopologyByExample.NatTopScottSpace)) (Y := (sp52)))
private theorem fact1339 : TopologyByExample.TDSpace (sp52) :=
  propLogic30 _ _ _ Shared03.fact345 Shared03.fact199 (fun _ _ ↦ «conditional_rule.product-t-d.forward» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1340 : ¬(T1Space (sp52)) :=
  have _h2916 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h2917 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic22 _ _ _ Shared03.fact347 («conditional_rule.product-t1» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1341 : ¬(TopologyByExample.KCSpace (sp52)) :=
  have _h2920 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h2921 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic74 _ _ _ Shared03.fact777 («conditional_rule.product-kc-space-factors» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1342 : ¬(T2Space (sp52)) :=
  have _h2924 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h2925 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact793 («conditional_rule.product-t2» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1343 : ¬(AlexandrovDiscrete (sp52)) :=
  have _h2928 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h2929 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact743 («conditional_rule.product-alexandrov» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1344 : ¬(ZeroDimensionalSpace (sp52)) :=
  have _h2932 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h2933 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact741 («conditional_rule.product-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1345 : ¬(Finite (sp52)) :=
  have _h2936 : Nonempty TopologyByExample.KhalimskyLine := condition361
  have _h2937 : Nonempty TopologyByExample.CantorTwoOriginsSpace := condition362
  propLogic15 _ _ _ Shared03.fact770 («conditional_rule.product-finite» (X := (TopologyByExample.KhalimskyLine)) (Y := (TopologyByExample.CantorTwoOriginsSpace)))
private theorem fact1346 : TopologyByExample.TDSpace (sp59) :=
  propLogic80 _ _ _ Shared03.fact309 Shared03.fact972 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1347 : ¬(T1Space (sp59)) :=
  propLogic28 _ _ _ Shared03.fact975 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1348 : ¬(TopologyByExample.KCSpace (sp59)) :=
  propLogic28 _ _ _ Shared02.fact1113 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1349 : ¬(T2Space (sp59)) :=
  propLogic28 _ _ _ Shared02.fact1129 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1350 : ¬(TopologyByExample.DSpace (sp59)) :=
  propLogic28 _ _ _ Shared03.fact959 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1351 : ¬(TopologyByExample.WellFilteredSpace (sp59)) :=
  propLogic28 _ _ _ Shared03.fact969 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1352 : ¬(TopologyByExample.SoberSpace (sp59)) :=
  propLogic28 _ _ _ Shared03.fact970 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1353 : ¬(AlexandrovDiscrete (sp59)) :=
  propLogic14 _ _ _ Shared03.fact282 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1354 : ¬(TopologyByExample.ScottTopologySpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact310 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1355 : ¬(TopologyByExample.BSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact288 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1356 : ¬(TopologyByExample.CSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact287 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1357 : ¬(TopologyByExample.CoreCompactSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact299 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1358 : ¬(CompactSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1359 : ¬(LocallyCompactSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact286 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1360 : ¬(PrespectralSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1361 : TopologyByExample.CoherentSpace (sp59) :=
  propLogic80 _ _ _ Shared03.fact291 Shared03.fact1268 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1362 : ¬(TopologicalSpace.NoetherianSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1363 : ¬(ZeroDimensionalSpace (sp59)) :=
  propLogic14 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1364 : ¬(Finite (sp59)) :=
  propLogic14 _ _ _ Shared03.fact305 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1365 : ¬(Countable (sp59)) :=
  propLogic14 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1366 : FirstCountableTopology (sp59) :=
  propLogic80 _ _ _ Shared03.fact307 Shared03.fact962 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1367 : SecondCountableTopology (sp59) :=
  propLogic80 _ _ _ Shared03.fact306 Shared03.fact966 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1368 : BaireSpace (sp59) :=
  propLogic80 _ _ _ Shared03.fact289 Shared03.fact953 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1369 : T0Space (sp59) :=
  propLogic80 _ _ _ Shared03.fact311 Shared03.fact968 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTwoTopsAlexSpace)))
private theorem fact1370 : ¬(TopologyByExample.TDSpace (sp19)) :=
  propLogic17 _ _ fact432 («conditional_rule.closed-extension-t-d» (X := (sp41)))
private theorem fact1371 : ¬(T1Space (sp19)) :=
  have _h2990 : Nonempty (sp41) := condition513
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp41)))
private theorem fact1372 : ¬(TopologyByExample.KCSpace (sp19)) :=
  have _h2993 : Nonempty (sp41) := condition513
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp41)))
private theorem fact1373 : ¬(T2Space (sp19)) :=
  have _h2996 : Nonempty (sp41) := condition513
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp41)))
private theorem fact1374 : TopologyByExample.DSpace (sp19) :=
  propLogic20 _ _ fact436 («conditional_rule.closed-extension-d-space» (X := (sp41)))
private theorem fact1375 : ¬(TopologyByExample.WellFilteredSpace (sp19)) :=
  propLogic17 _ _ fact437 («conditional_rule.closed-extension-well-filtered» (X := (sp41)))
private theorem fact1376 : ¬(TopologyByExample.SoberSpace (sp19)) :=
  propLogic17 _ _ fact438 («conditional_rule.closed-extension-sober» (X := (sp41)))
private theorem fact1377 : ¬(AlexandrovDiscrete (sp19)) :=
  propLogic16 _ _ fact439 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp41)))
private theorem fact1378 : ¬(TopologyByExample.ScottTopologySpace (sp19)) :=
  propLogic26 _ _ _ fact440 («conditional_rule.closed-extension-scott» (X := (sp41)))
private theorem fact1379 : ¬(TopologyByExample.BSpace (sp19)) :=
  propLogic17 _ _ fact441 («conditional_rule.closed-extension-b-space» (X := (sp41)))
private theorem fact1380 : ¬(TopologyByExample.CSpace (sp19)) :=
  propLogic17 _ _ fact442 («conditional_rule.closed-extension-c-space» (X := (sp41)))
private theorem fact1381 : ¬(TopologyByExample.CoreCompactSpace (sp19)) :=
  propLogic17 _ _ fact443 («conditional_rule.closed-extension-core-compact» (X := (sp41)))
private theorem fact1382 : ¬(CompactSpace (sp19)) :=
  propLogic17 _ _ fact444 («conditional_rule.closed-extension-compact» (X := (sp41)))
private theorem fact1383 : ¬(LocallyCompactSpace (sp19)) :=
  propLogic17 _ _ fact445 («conditional_rule.closed-extension-locally-compact» (X := (sp41)))
private theorem fact1384 : ¬(PrespectralSpace (sp19)) :=
  propLogic17 _ _ fact446 («conditional_rule.closed-extension-compact-open-basis» (X := (sp41)))
private theorem fact1385 : TopologyByExample.CoherentSpace (sp19) :=
  propLogic20 _ _ fact447 («conditional_rule.closed-extension-coherent» (X := (sp41)))
private theorem fact1386 : ¬(TopologicalSpace.NoetherianSpace (sp19)) :=
  propLogic17 _ _ fact448 («conditional_rule.closed-extension-noetherian» (X := (sp41)))
private theorem fact1387 : ¬(ZeroDimensionalSpace (sp19)) :=
  have _h3025 : Nonempty (sp41) := condition513
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp41)))
private theorem fact1388 : ¬(Finite (sp19)) :=
  propLogic17 _ _ fact450 («conditional_rule.closed-extension-finite» (X := (sp41)))
private theorem fact1389 : ¬(Countable (sp19)) :=
  propLogic17 _ _ fact451 («conditional_rule.closed-extension-countable» (X := (sp41)))
private theorem fact1390 : FirstCountableTopology (sp19) :=
  propLogic20 _ _ fact452 («conditional_rule.closed-extension-first-countable» (X := (sp41)))
private theorem fact1391 : SecondCountableTopology (sp19) :=
  propLogic20 _ _ fact453 («conditional_rule.closed-extension-second-countable» (X := (sp41)))
private theorem fact1392 : BaireSpace (sp19) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp41)))
private theorem fact1393 : T0Space (sp19) :=
  propLogic20 _ _ fact455 («conditional_rule.closed-extension-t0» (X := (sp41)))
private theorem fact1394 : ¬(TopologyByExample.TDSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact672 («conditional_rule.sum-t-d» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1395 : ¬(T1Space (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1002 («conditional_rule.sum-t1» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1396 : ¬(TopologyByExample.KCSpace (sp61)) :=
  propLogic28 _ _ _ Shared03.fact993 («conditional_rule.sum-kc-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1397 : ¬(T2Space (sp61)) :=
  propLogic28 _ _ _ Shared03.fact1004 («conditional_rule.sum-t2» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1398 : TopologyByExample.DSpace (sp61) :=
  propLogic80 _ _ _ Shared03.fact303 Shared03.fact684 («conditional_rule.sum-d-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1399 : TopologyByExample.WellFilteredSpace (sp61) :=
  propLogic80 _ _ _ Shared03.fact312 Shared03.fact686 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1400 : TopologyByExample.SoberSpace (sp61) :=
  propLogic80 _ _ _ Shared03.fact298 Shared03.fact685 («conditional_rule.sum-sober» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1401 : ¬(AlexandrovDiscrete (sp61)) :=
  propLogic14 _ _ _ Shared03.fact282 («conditional_rule.sum-alexandrov» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1402 : ¬(TopologyByExample.ScottTopologySpace (sp61)) :=
  propLogic14 _ _ _ Shared03.fact310 («conditional_rule.sum-scott» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1403 : ¬(TopologyByExample.BSpace (sp61)) :=
  propLogic14 _ _ _ Shared03.fact288 («conditional_rule.sum-b-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1404 : ¬(TopologyByExample.CSpace (sp61)) :=
  propLogic14 _ _ _ Shared03.fact287 («conditional_rule.sum-c-space» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1405 : ¬(TopologyByExample.CoreCompactSpace (sp61)) :=
  propLogic14 _ _ _ Shared03.fact299 («conditional_rule.sum-core-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1406 : ¬(CompactSpace (sp61)) :=
  propLogic14 _ _ _ Shared03.fact294 («conditional_rule.sum-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1407 : ¬(LocallyCompactSpace (sp61)) :=
  propLogic14 _ _ _ Shared03.fact286 («conditional_rule.sum-locally-compact» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1408 : ¬(PrespectralSpace (sp61)) :=
  propLogic14 _ _ _ Shared03.fact295 («conditional_rule.sum-compact-open-basis» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1409 : TopologyByExample.CoherentSpace (sp61) :=
  propLogic80 _ _ _ Shared03.fact291 Shared01.fact285 («conditional_rule.sum-coherent» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1410 : ¬(TopologicalSpace.NoetherianSpace (sp61)) :=
  propLogic14 _ _ _ Shared03.fact308 («conditional_rule.sum-noetherian» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1411 : ¬(ZeroDimensionalSpace (sp61)) :=
  propLogic14 _ _ _ Shared03.fact313 («conditional_rule.sum-zero-dimensional» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1412 : ¬(Finite (sp61)) :=
  propLogic14 _ _ _ Shared03.fact305 («conditional_rule.sum-finite» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1413 : ¬(Countable (sp61)) :=
  propLogic14 _ _ _ Shared03.fact302 («conditional_rule.sum-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1414 : FirstCountableTopology (sp61) :=
  propLogic80 _ _ _ Shared03.fact307 Shared03.fact715 («conditional_rule.sum-first-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1415 : SecondCountableTopology (sp61) :=
  propLogic80 _ _ _ Shared03.fact306 Shared03.fact714 («conditional_rule.sum-second-countable» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1416 : BaireSpace (sp61) :=
  propLogic80 _ _ _ Shared03.fact289 Shared00.fact401 («conditional_rule.sum-baire» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1417 : T0Space (sp61) :=
  propLogic80 _ _ _ Shared03.fact311 Shared03.fact671 («conditional_rule.sum-t0» (X := (TopologyByExample.KTopology)) (Y := (TopologyByExample.NatTopScottSpace)))
private theorem fact1418 : TopologyByExample.TDSpace (sp31) :=
  propLogic20 _ _ fact1346 («conditional_rule.open-extension-t-d» (X := (sp59)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1419 : Nonempty (sp59) := by
  have h3091 : Nonempty TopologyByExample.NatTwoTopsAlexSpace := condition1108
  let : Nonempty TopologyByExample.NatTwoTopsAlexSpace := h3091
  have h3090 : Nonempty (sp59) := inferInstance
  exact h3090
private theorem fact1420 : ¬(T1Space (sp31)) :=
  have _h3092 : Nonempty (sp59) := condition1419
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp59)))
private theorem fact1421 : ¬(TopologyByExample.KCSpace (sp31)) :=
  have _h3095 : Nonempty (sp59) := condition1419
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp59)))
private theorem fact1422 : ¬(T2Space (sp31)) :=
  have _h3098 : Nonempty (sp59) := condition1419
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp59)))
private theorem fact1423 : ¬(TopologyByExample.DSpace (sp31)) :=
  propLogic17 _ _ fact1350 («conditional_rule.open-extension-d-space» (X := (sp59)))
private theorem fact1424 : ¬(TopologyByExample.WellFilteredSpace (sp31)) :=
  propLogic17 _ _ fact1351 («conditional_rule.open-extension-well-filtered» (X := (sp59)))
private theorem fact1425 : ¬(TopologyByExample.SoberSpace (sp31)) :=
  propLogic17 _ _ fact1352 («conditional_rule.open-extension-sober» (X := (sp59)))
private theorem fact1426 : ¬(AlexandrovDiscrete (sp31)) :=
  propLogic17 _ _ fact1353 («conditional_rule.open-extension-alexandrov» (X := (sp59)))
private theorem fact1427 : ¬(TopologyByExample.ScottTopologySpace (sp31)) :=
  propLogic17 _ _ fact1354 («conditional_rule.open-extension-scott» (X := (sp59)))
private theorem fact1428 : ¬(TopologyByExample.BSpace (sp31)) :=
  propLogic17 _ _ fact1355 («conditional_rule.open-extension-b-space» (X := (sp59)))
private theorem fact1429 : ¬(TopologyByExample.CSpace (sp31)) :=
  propLogic17 _ _ fact1356 («conditional_rule.open-extension-c-space» (X := (sp59)))
private theorem fact1430 : ¬(TopologyByExample.CoreCompactSpace (sp31)) :=
  propLogic17 _ _ fact1357 («conditional_rule.open-extension-core-compact» (X := (sp59)))
private theorem fact1431 : CompactSpace (sp31) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp59)))
private theorem fact1432 : ¬(LocallyCompactSpace (sp31)) :=
  propLogic17 _ _ fact1359 («conditional_rule.open-extension-locally-compact» (X := (sp59)))
private theorem fact1433 : ¬(PrespectralSpace (sp31)) :=
  propLogic17 _ _ fact1360 («conditional_rule.open-extension-compact-open-basis» (X := (sp59)))
private theorem fact1434 : TopologyByExample.CoherentSpace (sp31) :=
  propLogic20 _ _ fact1361 («conditional_rule.open-extension-coherent» (X := (sp59)))
private theorem fact1435 : ¬(TopologicalSpace.NoetherianSpace (sp31)) :=
  propLogic17 _ _ fact1362 («conditional_rule.open-extension-noetherian» (X := (sp59)))
private theorem fact1436 : ¬(ZeroDimensionalSpace (sp31)) :=
  have _h3127 : Nonempty (sp59) := condition1419
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp59)))
private theorem fact1437 : ¬(Finite (sp31)) :=
  propLogic17 _ _ fact1364 («conditional_rule.open-extension-finite» (X := (sp59)))
private theorem fact1438 : ¬(Countable (sp31)) :=
  propLogic17 _ _ fact1365 («conditional_rule.open-extension-countable» (X := (sp59)))
private theorem fact1439 : FirstCountableTopology (sp31) :=
  propLogic20 _ _ fact1366 («conditional_rule.open-extension-first-countable» (X := (sp59)))
private theorem fact1440 : SecondCountableTopology (sp31) :=
  propLogic20 _ _ fact1367 («conditional_rule.open-extension-second-countable» (X := (sp59)))
private theorem fact1441 : BaireSpace (sp31) :=
  propLogic20 _ _ fact1368 («conditional_rule.open-extension-baire» (X := (sp59)))
private theorem fact1442 : T0Space (sp31) :=
  propLogic20 _ _ fact1369 («conditional_rule.open-extension-t0» (X := (sp59)))
private theorem fact1443 : ¬(TopologyByExample.TDSpace (sp4)) :=
  propLogic12 _ _ fact509 («conditional_rule.closed-extension-t-d» (X := (sp22)))
private theorem fact1444 : ¬(T1Space (sp4)) :=
  propLogic3 _ _ fact1443 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp4)))
private theorem fact1445 : ¬(TopologyByExample.WellFilteredSpace (sp4)) :=
  propLogic12 _ _ fact518 («conditional_rule.closed-extension-well-filtered» (X := (sp22)))
private theorem fact1446 : ¬(TopologyByExample.KCSpace (sp4)) :=
  propLogic1 _ _ fact1445 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp4)))
private theorem fact1447 : TopologyByExample.PathPreconnectedSpace (sp4) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp22)))
private theorem fact1448 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp22)) :=
  have _h3154 : Nonempty (sp41) := condition513
  propLogic25 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp41)))
private theorem fact1449 : ¬(TopologyByExample.ArcConnectedSpace (sp4)) :=
  propLogic24 _ _ fact1448 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp22)))
private theorem fact1450 : ¬(T2Space (sp4)) :=
  propLogic40 _ _ _ fact1447 fact1449 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp4)))
private theorem fact1451 : TopologyByExample.DSpace (sp4) :=
  propLogic2 _ _ fact517 («conditional_rule.closed-extension-d-space» (X := (sp22)))
private theorem fact1452 : ¬(TopologyByExample.SoberSpace (sp4)) :=
  propLogic12 _ _ fact519 («conditional_rule.closed-extension-sober» (X := (sp22)))
private theorem fact1453 : ¬(AlexandrovDiscrete (sp4)) :=
  propLogic24 _ _ fact520 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp22)))
private theorem fact1454 : ¬(TopologyByExample.ScottTopologySpace (sp4)) :=
  propLogic114 _ _ _ fact521 («conditional_rule.closed-extension-scott» (X := (sp22)))
private theorem fact1455 : ¬(TopologyByExample.BSpace (sp4)) :=
  propLogic12 _ _ fact522 («conditional_rule.closed-extension-b-space» (X := (sp22)))
private theorem fact1456 : ¬(TopologyByExample.CSpace (sp4)) :=
  propLogic12 _ _ fact523 («conditional_rule.closed-extension-c-space» (X := (sp22)))
private theorem fact1457 : ¬(TopologyByExample.CoreCompactSpace (sp4)) :=
  propLogic12 _ _ fact524 («conditional_rule.closed-extension-core-compact» (X := (sp22)))
private theorem fact1458 : CompactSpace (sp4) :=
  propLogic2 _ _ fact525 («conditional_rule.closed-extension-compact» (X := (sp22)))
private theorem fact1459 : ¬(LocallyCompactSpace (sp4)) :=
  propLogic12 _ _ fact526 («conditional_rule.closed-extension-locally-compact» (X := (sp22)))
private theorem fact1460 : ¬(PrespectralSpace (sp4)) :=
  propLogic12 _ _ fact527 («conditional_rule.closed-extension-compact-open-basis» (X := (sp22)))
private theorem fact1461 : TopologyByExample.CoherentSpace (sp4) :=
  propLogic2 _ _ fact528 («conditional_rule.closed-extension-coherent» (X := (sp22)))
private theorem fact1462 : ¬(TopologicalSpace.NoetherianSpace (sp4)) :=
  propLogic12 _ _ fact529 («conditional_rule.closed-extension-noetherian» (X := (sp22)))
private theorem fact1463 : PreconnectedSpace (sp4) :=
  propLogic7 _ _ fact1447 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp4)))
private theorem fact1464 : ¬(IndiscreteTopology (sp4)) :=
  propLogic1 _ _ fact1462 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp4)))
private theorem fact1465 : ¬(ZeroDimensionalSpace (sp4)) :=
  propLogic32 _ _ _ fact1463 fact1464 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp4)))
private theorem fact1466 : ¬(Finite (sp4)) :=
  propLogic12 _ _ fact531 («conditional_rule.closed-extension-finite» (X := (sp22)))
private theorem fact1467 : ¬(Countable (sp4)) :=
  propLogic12 _ _ fact532 («conditional_rule.closed-extension-countable» (X := (sp22)))
private theorem fact1468 : FirstCountableTopology (sp4) :=
  propLogic2 _ _ fact533 («conditional_rule.closed-extension-first-countable» (X := (sp22)))
private theorem fact1469 : SecondCountableTopology (sp4) :=
  propLogic2 _ _ fact534 («conditional_rule.closed-extension-second-countable» (X := (sp22)))
private theorem fact1470 : BaireSpace (sp4) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp22)))
private theorem fact1471 : T0Space (sp4) :=
  propLogic2 _ _ fact536 («conditional_rule.closed-extension-t0» (X := (sp22)))
private theorem fact1472 : ¬(TopologyByExample.TDSpace (sp36)) :=
  propLogic17 _ _ fact1394 («conditional_rule.open-extension-t-d» (X := (sp61)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1473 : Nonempty (sp61) := by
  have h3204 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  let : Nonempty TopologyByExample.NatTopScottSpace := h3204
  have h3203 : Nonempty (sp61) := inferInstance
  exact h3203
private theorem fact1474 : ¬(T1Space (sp36)) :=
  have _h3205 : Nonempty (sp61) := condition1473
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp61)))
private theorem fact1475 : ¬(TopologyByExample.KCSpace (sp36)) :=
  have _h3208 : Nonempty (sp61) := condition1473
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp61)))
private theorem fact1476 : ¬(T2Space (sp36)) :=
  have _h3211 : Nonempty (sp61) := condition1473
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp61)))
private theorem fact1477 : TopologyByExample.DSpace (sp36) :=
  propLogic20 _ _ fact1398 («conditional_rule.open-extension-d-space» (X := (sp61)))
private theorem fact1478 : TopologyByExample.WellFilteredSpace (sp36) :=
  propLogic20 _ _ fact1399 («conditional_rule.open-extension-well-filtered» (X := (sp61)))
private theorem fact1479 : TopologyByExample.SoberSpace (sp36) :=
  propLogic20 _ _ fact1400 («conditional_rule.open-extension-sober» (X := (sp61)))
private theorem fact1480 : ¬(AlexandrovDiscrete (sp36)) :=
  propLogic17 _ _ fact1401 («conditional_rule.open-extension-alexandrov» (X := (sp61)))
private theorem fact1481 : ¬(TopologyByExample.ScottTopologySpace (sp36)) :=
  propLogic17 _ _ fact1402 («conditional_rule.open-extension-scott» (X := (sp61)))
private theorem fact1482 : ¬(TopologyByExample.BSpace (sp36)) :=
  propLogic17 _ _ fact1403 («conditional_rule.open-extension-b-space» (X := (sp61)))
private theorem fact1483 : ¬(TopologyByExample.CSpace (sp36)) :=
  propLogic17 _ _ fact1404 («conditional_rule.open-extension-c-space» (X := (sp61)))
private theorem fact1484 : ¬(TopologyByExample.CoreCompactSpace (sp36)) :=
  propLogic17 _ _ fact1405 («conditional_rule.open-extension-core-compact» (X := (sp61)))
private theorem fact1485 : CompactSpace (sp36) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp61)))
private theorem fact1486 : ¬(LocallyCompactSpace (sp36)) :=
  propLogic17 _ _ fact1407 («conditional_rule.open-extension-locally-compact» (X := (sp61)))
private theorem fact1487 : ¬(PrespectralSpace (sp36)) :=
  propLogic17 _ _ fact1408 («conditional_rule.open-extension-compact-open-basis» (X := (sp61)))
private theorem fact1488 : TopologyByExample.CoherentSpace (sp36) :=
  propLogic20 _ _ fact1409 («conditional_rule.open-extension-coherent» (X := (sp61)))
private theorem fact1489 : ¬(TopologicalSpace.NoetherianSpace (sp36)) :=
  propLogic17 _ _ fact1410 («conditional_rule.open-extension-noetherian» (X := (sp61)))
private theorem fact1490 : ¬(ZeroDimensionalSpace (sp36)) :=
  have _h3240 : Nonempty (sp61) := condition1473
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp61)))
private theorem fact1491 : ¬(Finite (sp36)) :=
  propLogic17 _ _ fact1412 («conditional_rule.open-extension-finite» (X := (sp61)))
private theorem fact1492 : ¬(Countable (sp36)) :=
  propLogic17 _ _ fact1413 («conditional_rule.open-extension-countable» (X := (sp61)))
private theorem fact1493 : FirstCountableTopology (sp36) :=
  propLogic20 _ _ fact1414 («conditional_rule.open-extension-first-countable» (X := (sp61)))
private theorem fact1494 : SecondCountableTopology (sp36) :=
  propLogic20 _ _ fact1415 («conditional_rule.open-extension-second-countable» (X := (sp61)))
private theorem fact1495 : BaireSpace (sp36) :=
  propLogic20 _ _ fact1416 («conditional_rule.open-extension-baire» (X := (sp61)))
private theorem fact1496 : T0Space (sp36) :=
  propLogic20 _ _ fact1417 («conditional_rule.open-extension-t0» (X := (sp61)))
private theorem fact1497 : ¬(TopologyByExample.TDSpace (sp2)) :=
  propLogic17 _ _ fact555 («conditional_rule.closed-extension-t-d» (X := (sp14)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1498 : Nonempty (sp14) := by
  have h3258 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  let : Nonempty TopologyByExample.NatTopScottSpace := h3258
  have h3257 : Nonempty (sp14) := inferInstance
  exact h3257
private theorem fact1499 : ¬(T1Space (sp2)) :=
  have _h3259 : Nonempty (sp14) := condition1498
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp14)))
private theorem fact1500 : ¬(TopologyByExample.KCSpace (sp2)) :=
  have _h3262 : Nonempty (sp14) := condition1498
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp14)))
private theorem fact1501 : ¬(T2Space (sp2)) :=
  have _h3265 : Nonempty (sp14) := condition1498
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp14)))
private theorem fact1502 : ¬(TopologyByExample.DSpace (sp2)) :=
  propLogic17 _ _ fact560 («conditional_rule.closed-extension-d-space» (X := (sp14)))
private theorem fact1503 : ¬(TopologyByExample.WellFilteredSpace (sp2)) :=
  propLogic17 _ _ fact562 («conditional_rule.closed-extension-well-filtered» (X := (sp14)))
private theorem fact1504 : ¬(TopologyByExample.SoberSpace (sp2)) :=
  propLogic17 _ _ fact564 («conditional_rule.closed-extension-sober» (X := (sp14)))
private theorem fact1505 : ¬(AlexandrovDiscrete (sp2)) :=
  propLogic16 _ _ fact565 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp14)))
private theorem fact1506 : ¬(TopologyByExample.ScottTopologySpace (sp2)) :=
  propLogic26 _ _ _ fact567 («conditional_rule.closed-extension-scott» (X := (sp14)))
private theorem fact1507 : ¬(TopologyByExample.BSpace (sp2)) :=
  propLogic17 _ _ fact569 («conditional_rule.closed-extension-b-space» (X := (sp14)))
private theorem fact1508 : ¬(TopologyByExample.CSpace (sp2)) :=
  propLogic17 _ _ fact571 («conditional_rule.closed-extension-c-space» (X := (sp14)))
private theorem fact1509 : TopologyByExample.CoreCompactSpace (sp2) :=
  propLogic20 _ _ fact573 («conditional_rule.closed-extension-core-compact» (X := (sp14)))
private theorem fact1510 : ¬(CompactSpace (sp2)) :=
  propLogic17 _ _ fact575 («conditional_rule.closed-extension-compact» (X := (sp14)))
private theorem fact1511 : LocallyCompactSpace (sp2) :=
  propLogic20 _ _ fact577 («conditional_rule.closed-extension-locally-compact» (X := (sp14)))
private theorem fact1512 : PrespectralSpace (sp2) :=
  propLogic20 _ _ fact579 («conditional_rule.closed-extension-compact-open-basis» (X := (sp14)))
private theorem fact1513 : TopologyByExample.CoherentSpace (sp2) :=
  propLogic20 _ _ fact581 («conditional_rule.closed-extension-coherent» (X := (sp14)))
private theorem fact1514 : ¬(TopologicalSpace.NoetherianSpace (sp2)) :=
  propLogic17 _ _ fact583 («conditional_rule.closed-extension-noetherian» (X := (sp14)))
private theorem fact1515 : ¬(ZeroDimensionalSpace (sp2)) :=
  have _h3294 : Nonempty (sp14) := condition1498
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp14)))
private theorem fact1516 : ¬(Finite (sp2)) :=
  propLogic17 _ _ fact585 («conditional_rule.closed-extension-finite» (X := (sp14)))
private theorem fact1517 : Countable (sp2) :=
  propLogic20 _ _ fact587 («conditional_rule.closed-extension-countable» (X := (sp14)))
private theorem fact1518 : FirstCountableTopology (sp2) :=
  propLogic20 _ _ fact589 («conditional_rule.closed-extension-first-countable» (X := (sp14)))
private theorem fact1519 : SecondCountableTopology (sp2) :=
  propLogic20 _ _ fact591 («conditional_rule.closed-extension-second-countable» (X := (sp14)))
private theorem fact1520 : BaireSpace (sp2) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp14)))
private theorem fact1521 : T0Space (sp2) :=
  propLogic20 _ _ fact595 («conditional_rule.closed-extension-t0» (X := (sp14)))
private theorem fact1522 : TopologyByExample.TDSpace (sp18) :=
  propLogic20 _ _ fact596 («conditional_rule.closed-extension-t-d» (X := (sp40)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1523 : Nonempty (sp40) := by
  have h3312 : Nonempty TopologyByExample.KhalimskyLine := condition361
  let : Nonempty TopologyByExample.KhalimskyLine := h3312
  have h3311 : Nonempty (sp40) := inferInstance
  exact h3311
private theorem fact1524 : ¬(T1Space (sp18)) :=
  have _h3313 : Nonempty (sp40) := condition1523
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp40)))
private theorem fact1525 : ¬(TopologyByExample.KCSpace (sp18)) :=
  have _h3316 : Nonempty (sp40) := condition1523
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp40)))
private theorem fact1526 : ¬(T2Space (sp18)) :=
  have _h3319 : Nonempty (sp40) := condition1523
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp40)))
private theorem fact1527 : ¬(TopologyByExample.DSpace (sp18)) :=
  propLogic17 _ _ fact559 («conditional_rule.closed-extension-d-space» (X := (sp40)))
private theorem fact1528 : ¬(TopologyByExample.WellFilteredSpace (sp18)) :=
  propLogic17 _ _ fact561 («conditional_rule.closed-extension-well-filtered» (X := (sp40)))
private theorem fact1529 : ¬(TopologyByExample.SoberSpace (sp18)) :=
  propLogic17 _ _ fact563 («conditional_rule.closed-extension-sober» (X := (sp40)))
private theorem fact1530 : ¬(AlexandrovDiscrete (sp18)) :=
  propLogic16 _ _ fact600 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp40)))
private theorem fact1531 : ¬(TopologyByExample.ScottTopologySpace (sp18)) :=
  propLogic26 _ _ _ fact566 («conditional_rule.closed-extension-scott» (X := (sp40)))
private theorem fact1532 : ¬(TopologyByExample.BSpace (sp18)) :=
  propLogic17 _ _ fact568 («conditional_rule.closed-extension-b-space» (X := (sp40)))
private theorem fact1533 : ¬(TopologyByExample.CSpace (sp18)) :=
  propLogic17 _ _ fact570 («conditional_rule.closed-extension-c-space» (X := (sp40)))
private theorem fact1534 : TopologyByExample.CoreCompactSpace (sp18) :=
  propLogic20 _ _ fact572 («conditional_rule.closed-extension-core-compact» (X := (sp40)))
private theorem fact1535 : ¬(CompactSpace (sp18)) :=
  propLogic17 _ _ fact574 («conditional_rule.closed-extension-compact» (X := (sp40)))
private theorem fact1536 : LocallyCompactSpace (sp18) :=
  propLogic20 _ _ fact576 («conditional_rule.closed-extension-locally-compact» (X := (sp40)))
private theorem fact1537 : PrespectralSpace (sp18) :=
  propLogic20 _ _ fact578 («conditional_rule.closed-extension-compact-open-basis» (X := (sp40)))
private theorem fact1538 : TopologyByExample.CoherentSpace (sp18) :=
  propLogic20 _ _ fact580 («conditional_rule.closed-extension-coherent» (X := (sp40)))
private theorem fact1539 : ¬(TopologicalSpace.NoetherianSpace (sp18)) :=
  propLogic17 _ _ fact582 («conditional_rule.closed-extension-noetherian» (X := (sp40)))
private theorem fact1540 : ¬(ZeroDimensionalSpace (sp18)) :=
  have _h3348 : Nonempty (sp40) := condition1523
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp40)))
private theorem fact1541 : ¬(Finite (sp18)) :=
  propLogic17 _ _ fact602 («conditional_rule.closed-extension-finite» (X := (sp40)))
private theorem fact1542 : Countable (sp18) :=
  propLogic20 _ _ fact586 («conditional_rule.closed-extension-countable» (X := (sp40)))
private theorem fact1543 : FirstCountableTopology (sp18) :=
  propLogic20 _ _ fact588 («conditional_rule.closed-extension-first-countable» (X := (sp40)))
private theorem fact1544 : SecondCountableTopology (sp18) :=
  propLogic20 _ _ fact590 («conditional_rule.closed-extension-second-countable» (X := (sp40)))
private theorem fact1545 : BaireSpace (sp18) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp40)))
private theorem fact1546 : T0Space (sp18) :=
  propLogic20 _ _ fact594 («conditional_rule.closed-extension-t0» (X := (sp40)))
private theorem fact1547 : ¬(TopologyByExample.TDSpace (sp15)) :=
  propLogic17 _ _ fact603 («conditional_rule.closed-extension-t-d» (X := (sp38)))
private theorem fact1548 : ¬(T1Space (sp15)) :=
  have _h3365 : Nonempty (sp38) := condition682
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp38)))
private theorem fact1549 : ¬(TopologyByExample.KCSpace (sp15)) :=
  have _h3368 : Nonempty (sp38) := condition682
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp38)))
private theorem fact1550 : ¬(T2Space (sp15)) :=
  have _h3371 : Nonempty (sp38) := condition682
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp38)))
private theorem fact1551 : TopologyByExample.DSpace (sp15) :=
  propLogic20 _ _ fact607 («conditional_rule.closed-extension-d-space» (X := (sp38)))
private theorem fact1552 : ¬(TopologyByExample.WellFilteredSpace (sp15)) :=
  propLogic17 _ _ fact608 («conditional_rule.closed-extension-well-filtered» (X := (sp38)))
private theorem fact1553 : ¬(TopologyByExample.SoberSpace (sp15)) :=
  propLogic17 _ _ fact609 («conditional_rule.closed-extension-sober» (X := (sp38)))
private theorem fact1554 : ¬(AlexandrovDiscrete (sp15)) :=
  propLogic16 _ _ fact610 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp38)))
private theorem fact1555 : ¬(TopologyByExample.ScottTopologySpace (sp15)) :=
  propLogic26 _ _ _ fact611 («conditional_rule.closed-extension-scott» (X := (sp38)))
private theorem fact1556 : ¬(TopologyByExample.BSpace (sp15)) :=
  propLogic17 _ _ fact612 («conditional_rule.closed-extension-b-space» (X := (sp38)))
private theorem fact1557 : ¬(TopologyByExample.CSpace (sp15)) :=
  propLogic17 _ _ fact613 («conditional_rule.closed-extension-c-space» (X := (sp38)))
private theorem fact1558 : TopologyByExample.CoreCompactSpace (sp15) :=
  propLogic20 _ _ fact614 («conditional_rule.closed-extension-core-compact» (X := (sp38)))
private theorem fact1559 : ¬(CompactSpace (sp15)) :=
  propLogic17 _ _ fact615 («conditional_rule.closed-extension-compact» (X := (sp38)))
private theorem fact1560 : LocallyCompactSpace (sp15) :=
  propLogic20 _ _ fact616 («conditional_rule.closed-extension-locally-compact» (X := (sp38)))
private theorem fact1561 : PrespectralSpace (sp15) :=
  propLogic20 _ _ fact617 («conditional_rule.closed-extension-compact-open-basis» (X := (sp38)))
private theorem fact1562 : TopologyByExample.CoherentSpace (sp15) :=
  propLogic20 _ _ fact618 («conditional_rule.closed-extension-coherent» (X := (sp38)))
private theorem fact1563 : ¬(TopologicalSpace.NoetherianSpace (sp15)) :=
  propLogic17 _ _ fact619 («conditional_rule.closed-extension-noetherian» (X := (sp38)))
private theorem fact1564 : ¬(ZeroDimensionalSpace (sp15)) :=
  have _h3400 : Nonempty (sp38) := condition682
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp38)))
private theorem fact1565 : ¬(Finite (sp15)) :=
  propLogic17 _ _ fact621 («conditional_rule.closed-extension-finite» (X := (sp38)))
private theorem fact1566 : Countable (sp15) :=
  propLogic20 _ _ fact622 («conditional_rule.closed-extension-countable» (X := (sp38)))
private theorem fact1567 : FirstCountableTopology (sp15) :=
  propLogic20 _ _ fact623 («conditional_rule.closed-extension-first-countable» (X := (sp38)))
private theorem fact1568 : SecondCountableTopology (sp15) :=
  propLogic20 _ _ fact624 («conditional_rule.closed-extension-second-countable» (X := (sp38)))
private theorem fact1569 : BaireSpace (sp15) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp38)))
private theorem fact1570 : T0Space (sp15) :=
  propLogic20 _ _ fact626 («conditional_rule.closed-extension-t0» (X := (sp38)))
private theorem fact1571 : TopologyByExample.TDSpace (sp42) :=
  propLogic20 _ _ fact627 («conditional_rule.closed-extension-t-d» (X := (sp68)))
private theorem fact1572 : ¬(T1Space (sp42)) :=
  have _h3417 : Nonempty (sp68) := condition707
  propLogic25 _ («conditional_rule.closed-extension-not-t1» (X := (sp68)))
private theorem fact1573 : ¬(TopologyByExample.KCSpace (sp42)) :=
  have _h3420 : Nonempty (sp68) := condition707
  propLogic25 _ («conditional_rule.closed-extension-not-kc-space» (X := (sp68)))
private theorem fact1574 : ¬(T2Space (sp42)) :=
  have _h3423 : Nonempty (sp68) := condition707
  propLogic25 _ («conditional_rule.closed-extension-not-t2» (X := (sp68)))
private theorem fact1575 : TopologyByExample.DSpace (sp42) :=
  propLogic20 _ _ fact631 («conditional_rule.closed-extension-d-space» (X := (sp68)))
private theorem fact1576 : ¬(TopologyByExample.WellFilteredSpace (sp42)) :=
  propLogic17 _ _ fact632 («conditional_rule.closed-extension-well-filtered» (X := (sp68)))
private theorem fact1577 : ¬(TopologyByExample.SoberSpace (sp42)) :=
  propLogic17 _ _ fact633 («conditional_rule.closed-extension-sober» (X := (sp68)))
private theorem fact1578 : ¬(AlexandrovDiscrete (sp42)) :=
  propLogic16 _ _ fact634 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp68)))
private theorem fact1579 : ¬(TopologyByExample.ScottTopologySpace (sp42)) :=
  propLogic26 _ _ _ fact635 («conditional_rule.closed-extension-scott» (X := (sp68)))
private theorem fact1580 : ¬(TopologyByExample.BSpace (sp42)) :=
  propLogic17 _ _ fact636 («conditional_rule.closed-extension-b-space» (X := (sp68)))
private theorem fact1581 : ¬(TopologyByExample.CSpace (sp42)) :=
  propLogic17 _ _ fact637 («conditional_rule.closed-extension-c-space» (X := (sp68)))
private theorem fact1582 : TopologyByExample.CoreCompactSpace (sp42) :=
  propLogic20 _ _ fact638 («conditional_rule.closed-extension-core-compact» (X := (sp68)))
private theorem fact1583 : ¬(CompactSpace (sp42)) :=
  propLogic17 _ _ fact639 («conditional_rule.closed-extension-compact» (X := (sp68)))
private theorem fact1584 : LocallyCompactSpace (sp42) :=
  propLogic20 _ _ fact640 («conditional_rule.closed-extension-locally-compact» (X := (sp68)))
private theorem fact1585 : PrespectralSpace (sp42) :=
  propLogic20 _ _ fact641 («conditional_rule.closed-extension-compact-open-basis» (X := (sp68)))
private theorem fact1586 : TopologyByExample.CoherentSpace (sp42) :=
  propLogic20 _ _ fact642 («conditional_rule.closed-extension-coherent» (X := (sp68)))
private theorem fact1587 : ¬(TopologicalSpace.NoetherianSpace (sp42)) :=
  propLogic17 _ _ fact643 («conditional_rule.closed-extension-noetherian» (X := (sp68)))
private theorem fact1588 : ¬(ZeroDimensionalSpace (sp42)) :=
  have _h3452 : Nonempty (sp68) := condition707
  propLogic25 _ («conditional_rule.closed-extension-not-zero-dimensional» (X := (sp68)))
private theorem fact1589 : ¬(Finite (sp42)) :=
  propLogic17 _ _ fact645 («conditional_rule.closed-extension-finite» (X := (sp68)))
private theorem fact1590 : Countable (sp42) :=
  propLogic20 _ _ fact646 («conditional_rule.closed-extension-countable» (X := (sp68)))
private theorem fact1591 : FirstCountableTopology (sp42) :=
  propLogic20 _ _ fact647 («conditional_rule.closed-extension-first-countable» (X := (sp68)))
private theorem fact1592 : SecondCountableTopology (sp42) :=
  propLogic20 _ _ fact648 («conditional_rule.closed-extension-second-countable» (X := (sp68)))
private theorem fact1593 : BaireSpace (sp42) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp68)))
private theorem fact1594 : T0Space (sp42) :=
  propLogic20 _ _ fact650 («conditional_rule.closed-extension-t0» (X := (sp68)))
private theorem fact1595 : TopologyByExample.DSpace (sp57) :=
  propLogic19 _ _ _ Shared03.fact684 Shared03.fact329 («conditional_rule.sum-d-space» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1596 : TopologyByExample.WellFilteredSpace (sp57) :=
  propLogic19 _ _ _ Shared03.fact686 Shared03.fact349 («conditional_rule.sum-well-filtered» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1597 : TopologyByExample.SoberSpace (sp57) :=
  propLogic19 _ _ _ Shared03.fact685 Shared03.fact343 («conditional_rule.sum-sober» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1598 : TopologyByExample.ScottTopologySpace (sp57) :=
  propLogic19 _ _ _ Shared01.fact1340 Shared03.fact340 («conditional_rule.sum-scott» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1599 : BaireSpace (sp57) :=
  propLogic19 _ _ _ Shared00.fact401 Shared03.fact317 («conditional_rule.sum-baire» (X := (TopologyByExample.NatTopScottSpace)) (Y := (TopologyByExample.KhalimskyLine)))
private theorem fact1600 : ¬(TopologyByExample.TDSpace (sp3)) :=
  propLogic12 _ _ fact681 («conditional_rule.closed-extension-t-d» (X := (sp17)))
private theorem fact1601 : ¬(T1Space (sp3)) :=
  propLogic3 _ _ fact1600 (fun _ ↦ «conditional_rule.t1-implies-t-d» (X := (sp3)))
private theorem fact1602 : ¬(TopologyByExample.WellFilteredSpace (sp3)) :=
  propLogic12 _ _ fact687 («conditional_rule.closed-extension-well-filtered» (X := (sp17)))
private theorem fact1603 : ¬(TopologyByExample.KCSpace (sp3)) :=
  propLogic1 _ _ fact1602 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp3)))
private theorem fact1604 : TopologyByExample.PathPreconnectedSpace (sp3) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp17)))
private theorem fact1605 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp17)) :=
  have _h3489 : Nonempty (sp38) := condition682
  propLogic25 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp38)))
private theorem fact1606 : ¬(TopologyByExample.ArcConnectedSpace (sp3)) :=
  propLogic24 _ _ fact1605 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp17)))
private theorem fact1607 : ¬(T2Space (sp3)) :=
  propLogic40 _ _ _ fact1604 fact1606 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp3)))
private theorem fact1608 : TopologyByExample.DSpace (sp3) :=
  propLogic2 _ _ fact686 («conditional_rule.closed-extension-d-space» (X := (sp17)))
private theorem fact1609 : ¬(TopologyByExample.SoberSpace (sp3)) :=
  propLogic12 _ _ fact688 («conditional_rule.closed-extension-sober» (X := (sp17)))
private theorem fact1610 : ¬(AlexandrovDiscrete (sp3)) :=
  propLogic24 _ _ fact689 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp17)))
private theorem fact1611 : ¬(TopologyByExample.ScottTopologySpace (sp3)) :=
  propLogic114 _ _ _ fact690 («conditional_rule.closed-extension-scott» (X := (sp17)))
private theorem fact1612 : ¬(TopologyByExample.BSpace (sp3)) :=
  propLogic12 _ _ fact691 («conditional_rule.closed-extension-b-space» (X := (sp17)))
private theorem fact1613 : ¬(TopologyByExample.CSpace (sp3)) :=
  propLogic12 _ _ fact692 («conditional_rule.closed-extension-c-space» (X := (sp17)))
private theorem fact1614 : TopologyByExample.CoreCompactSpace (sp3) :=
  propLogic2 _ _ fact693 («conditional_rule.closed-extension-core-compact» (X := (sp17)))
private theorem fact1615 : CompactSpace (sp3) :=
  propLogic2 _ _ fact694 («conditional_rule.closed-extension-compact» (X := (sp17)))
private theorem fact1616 : LocallyCompactSpace (sp3) :=
  propLogic2 _ _ fact695 («conditional_rule.closed-extension-locally-compact» (X := (sp17)))
private theorem fact1617 : PrespectralSpace (sp3) :=
  propLogic2 _ _ fact696 («conditional_rule.closed-extension-compact-open-basis» (X := (sp17)))
private theorem fact1618 : TopologyByExample.CoherentSpace (sp3) :=
  propLogic2 _ _ fact697 («conditional_rule.closed-extension-coherent» (X := (sp17)))
private theorem fact1619 : ¬(TopologicalSpace.NoetherianSpace (sp3)) :=
  propLogic12 _ _ fact698 («conditional_rule.closed-extension-noetherian» (X := (sp17)))
private theorem fact1620 : PreconnectedSpace (sp3) :=
  propLogic7 _ _ fact1604 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp3)))
private theorem fact1621 : ¬(IndiscreteTopology (sp3)) :=
  propLogic1 _ _ fact1619 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp3)))
private theorem fact1622 : ¬(ZeroDimensionalSpace (sp3)) :=
  propLogic32 _ _ _ fact1620 fact1621 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp3)))
private theorem fact1623 : ¬(Finite (sp3)) :=
  propLogic12 _ _ fact700 («conditional_rule.closed-extension-finite» (X := (sp17)))
private theorem fact1624 : Countable (sp3) :=
  propLogic2 _ _ fact701 («conditional_rule.closed-extension-countable» (X := (sp17)))
private theorem fact1625 : FirstCountableTopology (sp3) :=
  propLogic2 _ _ fact702 («conditional_rule.closed-extension-first-countable» (X := (sp17)))
private theorem fact1626 : SecondCountableTopology (sp3) :=
  propLogic2 _ _ fact703 («conditional_rule.closed-extension-second-countable» (X := (sp17)))
private theorem fact1627 : BaireSpace (sp3) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp17)))
private theorem fact1628 : T0Space (sp3) :=
  propLogic2 _ _ fact705 («conditional_rule.closed-extension-t0» (X := (sp17)))
private theorem fact1629 : TopologyByExample.TDSpace (sp23) :=
  propLogic2 _ _ fact706 («conditional_rule.closed-extension-t-d» (X := (sp45)))
private theorem fact1630 : TopologyByExample.PathPreconnectedSpace (sp23) :=
  propLogic5 _ («conditional_rule.closed-extension-path-connected» (X := (sp45)))
private theorem fact1631 : PreconnectedSpace (sp23) :=
  propLogic7 _ _ fact1630 (fun _ ↦ «conditional_rule.path-connected-implies-connected» (X := (sp23)))
private theorem fact1632 : TopologyByExample.HasIsolatedPoint (sp23) :=
  propLogic5 _ («conditional_rule.closed-extension-isolated-point» (X := (sp45)))
private theorem fact1633 : PreconnectedSpace (sp45) :=
  propLogic5 _ («conditional_rule.open-extension-connected» (X := (sp68)))
private theorem fact1634 : ¬(TotallyDisconnectedSpace (sp68)) :=
  propLogic15 _ _ _ Shared01.fact495 («conditional_rule.sum-totally-disconnected» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1635 : ¬(TopologyByExample.HasDispersionPoint (sp45)) :=
  propLogic132 _ _ fact1634 («conditional_rule.open-extension-dispersion-point» (X := (sp68)))
private theorem fact1636 : ¬(CompletelyNormalSpace (sp68)) :=
  propLogic15 _ _ _ Shared01.fact480 («conditional_rule.sum-completely-normal» (X := (TopologyByExample.KhalimskyLine)) (Y := (CofiniteTopology ℕ)))
private theorem fact1637 : ¬(CompletelyNormalSpace (sp45)) :=
  propLogic17 _ _ fact1636 («conditional_rule.open-extension-completely-normal» (X := (sp68)))
private theorem fact1638 : ¬(TopologyByExample.BiconnectedSpace (sp45)) :=
  propLogic134 _ _ _ _ fact708 fact1635 fact1637 (fun h1 _ h3 ↦ «conditional_rule.not-t1-biconnected-not-dispersion-implies-completely-normal» (X := (sp45)) (h1 := h1) (h3 := h3))
private theorem fact1639 : ¬(TopologyByExample.BiconnectedSpace (sp23)) :=
  propLogic135 _ _ _ fact1633 fact1638 («conditional_rule.closed-extension-biconnected-reflection» (X := (sp45)))
private theorem fact1640 : ¬(Subsingleton (sp23)) :=
  propLogic3 _ _ fact1639 (fun _ ↦ «conditional_rule.subsingleton-implies-biconnected» (X := (sp23)))
private theorem fact1641 : ¬(T1Space (sp23)) :=
  propLogic11 _ _ _ _ fact1631 fact1632 fact1640 (fun _ _ _ ↦ «conditional_rule.connected-t1-has-isolated-point-implies-subsingleton» (X := (sp23)))
private theorem fact1642 : ¬(TopologyByExample.WellFilteredSpace (sp23)) :=
  propLogic12 _ _ fact712 («conditional_rule.closed-extension-well-filtered» (X := (sp45)))
private theorem fact1643 : ¬(TopologyByExample.KCSpace (sp23)) :=
  propLogic1 _ _ fact1642 (fun _ ↦ «conditional_rule.kc-implies-well-filtered» (X := (sp23)))
private theorem fact1644 : ¬(TopologyByExample.TotallyPathDisconnectedSpace (sp45)) :=
  have _h3568 : Nonempty (sp68) := condition707
  propLogic25 _ («conditional_rule.open-extension-not-totally-path-disconnected» (X := (sp68)))
private theorem fact1645 : ¬(TopologyByExample.ArcConnectedSpace (sp23)) :=
  propLogic24 _ _ fact1644 («conditional_rule.closed-extension-nonconstant-path-not-arc-connected» (X := (sp45)))
private theorem fact1646 : ¬(T2Space (sp23)) :=
  propLogic40 _ _ _ fact1630 fact1645 (fun _ _ ↦ «conditional_rule.hausdorff-path-connected-implies-arc-connected» (X := (sp23)))
private theorem fact1647 : TopologyByExample.DSpace (sp23) :=
  propLogic2 _ _ fact711 («conditional_rule.closed-extension-d-space» (X := (sp45)))
private theorem fact1648 : ¬(TopologyByExample.SoberSpace (sp23)) :=
  propLogic12 _ _ fact713 («conditional_rule.closed-extension-sober» (X := (sp45)))
private theorem fact1649 : ¬(AlexandrovDiscrete (sp23)) :=
  propLogic24 _ _ fact714 («conditional_rule.closed-extension-alexandrov-reflection» (X := (sp45)))
private theorem fact1650 : ¬(TopologyByExample.ScottTopologySpace (sp23)) :=
  propLogic114 _ _ _ fact715 («conditional_rule.closed-extension-scott» (X := (sp45)))
private theorem fact1651 : ¬(TopologyByExample.BSpace (sp23)) :=
  propLogic12 _ _ fact716 («conditional_rule.closed-extension-b-space» (X := (sp45)))
private theorem fact1652 : ¬(TopologyByExample.CSpace (sp23)) :=
  propLogic12 _ _ fact717 («conditional_rule.closed-extension-c-space» (X := (sp45)))
private theorem fact1653 : TopologyByExample.CoreCompactSpace (sp23) :=
  propLogic2 _ _ fact718 («conditional_rule.closed-extension-core-compact» (X := (sp45)))
private theorem fact1654 : CompactSpace (sp23) :=
  propLogic2 _ _ fact719 («conditional_rule.closed-extension-compact» (X := (sp45)))
private theorem fact1655 : LocallyCompactSpace (sp23) :=
  propLogic2 _ _ fact720 («conditional_rule.closed-extension-locally-compact» (X := (sp45)))
private theorem fact1656 : PrespectralSpace (sp23) :=
  propLogic2 _ _ fact721 («conditional_rule.closed-extension-compact-open-basis» (X := (sp45)))
private theorem fact1657 : TopologyByExample.CoherentSpace (sp23) :=
  propLogic2 _ _ fact722 («conditional_rule.closed-extension-coherent» (X := (sp45)))
private theorem fact1658 : ¬(TopologicalSpace.NoetherianSpace (sp23)) :=
  propLogic12 _ _ fact723 («conditional_rule.closed-extension-noetherian» (X := (sp45)))
private theorem fact1659 : ¬(IndiscreteTopology (sp23)) :=
  propLogic1 _ _ fact1658 (fun _ ↦ «conditional_rule.indiscrete-implies-noetherian» (X := (sp23)))
private theorem fact1660 : ¬(ZeroDimensionalSpace (sp23)) :=
  propLogic32 _ _ _ fact1631 fact1659 (fun _ _ ↦ «conditional_rule.connected-zero-dimensional-implies-indiscrete» (X := (sp23)))
private theorem fact1661 : ¬(Finite (sp23)) :=
  propLogic12 _ _ fact725 («conditional_rule.closed-extension-finite» (X := (sp45)))
private theorem fact1662 : Countable (sp23) :=
  propLogic2 _ _ fact726 («conditional_rule.closed-extension-countable» (X := (sp45)))
private theorem fact1663 : FirstCountableTopology (sp23) :=
  propLogic2 _ _ fact727 («conditional_rule.closed-extension-first-countable» (X := (sp45)))
private theorem fact1664 : SecondCountableTopology (sp23) :=
  propLogic2 _ _ fact728 («conditional_rule.closed-extension-second-countable» (X := (sp45)))
private theorem fact1665 : BaireSpace (sp23) :=
  propLogic5 _ («conditional_rule.closed-extension-baire» (X := (sp45)))
private theorem fact1666 : T0Space (sp23) :=
  propLogic2 _ _ fact730 («conditional_rule.closed-extension-t0» (X := (sp45)))
private theorem fact1667 : ¬(TopologyByExample.TDSpace (sp30)) :=
  propLogic17 _ _ Shared00.fact1255 («conditional_rule.open-extension-t-d» (X := (sp57)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
private theorem condition1668 : Nonempty (sp57) := by
  have h3616 : Nonempty TopologyByExample.NatTopScottSpace := condition511
  let : Nonempty TopologyByExample.NatTopScottSpace := h3616
  have h3615 : Nonempty (sp57) := inferInstance
  exact h3615
private theorem fact1669 : ¬(T1Space (sp30)) :=
  have _h3617 : Nonempty (sp57) := condition1668
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (sp57)))
private theorem fact1670 : ¬(TopologyByExample.KCSpace (sp30)) :=
  have _h3620 : Nonempty (sp57) := condition1668
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (sp57)))
private theorem fact1671 : ¬(T2Space (sp30)) :=
  have _h3623 : Nonempty (sp57) := condition1668
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (sp57)))
private theorem fact1672 : TopologyByExample.DSpace (sp30) :=
  propLogic20 _ _ fact1595 («conditional_rule.open-extension-d-space» (X := (sp57)))
private theorem fact1673 : TopologyByExample.WellFilteredSpace (sp30) :=
  propLogic20 _ _ fact1596 («conditional_rule.open-extension-well-filtered» (X := (sp57)))
private theorem fact1674 : TopologyByExample.SoberSpace (sp30) :=
  propLogic20 _ _ fact1597 («conditional_rule.open-extension-sober» (X := (sp57)))
private theorem fact1675 : ¬(AlexandrovDiscrete (sp30)) :=
  propLogic17 _ _ Shared00.fact1240 («conditional_rule.open-extension-alexandrov» (X := (sp57)))
private theorem fact1676 : TopologyByExample.ScottTopologySpace (sp30) :=
  propLogic20 _ _ fact1598 («conditional_rule.open-extension-scott» (X := (sp57)))
private theorem fact1677 : TopologyByExample.BSpace (sp30) :=
  propLogic20 _ _ Shared00.fact1241 («conditional_rule.open-extension-b-space» (X := (sp57)))
private theorem fact1678 : TopologyByExample.CSpace (sp30) :=
  propLogic20 _ _ Shared00.fact1242 («conditional_rule.open-extension-c-space» (X := (sp57)))
private theorem fact1679 : TopologyByExample.CoreCompactSpace (sp30) :=
  propLogic20 _ _ Shared00.fact1247 («conditional_rule.open-extension-core-compact» (X := (sp57)))
private theorem fact1680 : CompactSpace (sp30) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (sp57)))
private theorem fact1681 : LocallyCompactSpace (sp30) :=
  propLogic20 _ _ Shared00.fact1252 («conditional_rule.open-extension-locally-compact» (X := (sp57)))
private theorem fact1682 : PrespectralSpace (sp30) :=
  propLogic20 _ _ Shared00.fact1246 («conditional_rule.open-extension-compact-open-basis» (X := (sp57)))
private theorem fact1683 : TopologyByExample.CoherentSpace (sp30) :=
  propLogic20 _ _ Shared00.fact1244 («conditional_rule.open-extension-coherent» (X := (sp57)))
private theorem fact1684 : ¬(TopologicalSpace.NoetherianSpace (sp30)) :=
  propLogic17 _ _ Shared00.fact1253 («conditional_rule.open-extension-noetherian» (X := (sp57)))
private theorem fact1685 : ¬(ZeroDimensionalSpace (sp30)) :=
  have _h3652 : Nonempty (sp57) := condition1668
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (sp57)))
private theorem fact1686 : ¬(Finite (sp30)) :=
  propLogic17 _ _ Shared00.fact1249 («conditional_rule.open-extension-finite» (X := (sp57)))
private theorem fact1687 : Countable (sp30) :=
  propLogic20 _ _ Shared00.fact1248 («conditional_rule.open-extension-countable» (X := (sp57)))
private theorem fact1688 : FirstCountableTopology (sp30) :=
  propLogic20 _ _ Shared00.fact1250 («conditional_rule.open-extension-first-countable» (X := (sp57)))
private theorem fact1689 : SecondCountableTopology (sp30) :=
  propLogic20 _ _ Shared00.fact1254 («conditional_rule.open-extension-second-countable» (X := (sp57)))
private theorem fact1690 : BaireSpace (sp30) :=
  propLogic20 _ _ fact1599 («conditional_rule.open-extension-baire» (X := (sp57)))
private theorem fact1691 : T0Space (sp30) :=
  propLogic20 _ _ Shared00.fact1256 («conditional_rule.open-extension-t0» (X := (sp57)))
private theorem fact1692 : TopologyByExample.TDSpace (sp64) :=
  propLogic20 _ _ Shared03.fact345 («conditional_rule.open-extension-t-d» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1693 : ¬(T1Space (sp64)) :=
  have _h3669 : Nonempty TopologyByExample.KhalimskyLine := condition361
  propLogic25 _ («conditional_rule.open-extension-not-t1» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1694 : ¬(TopologyByExample.KCSpace (sp64)) :=
  have _h3672 : Nonempty TopologyByExample.KhalimskyLine := condition361
  propLogic25 _ («conditional_rule.open-extension-not-kc-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1695 : ¬(T2Space (sp64)) :=
  have _h3675 : Nonempty TopologyByExample.KhalimskyLine := condition361
  propLogic25 _ («conditional_rule.open-extension-not-t2» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1696 : TopologyByExample.DSpace (sp64) :=
  propLogic20 _ _ Shared03.fact329 («conditional_rule.open-extension-d-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1697 : TopologyByExample.WellFilteredSpace (sp64) :=
  propLogic20 _ _ Shared03.fact349 («conditional_rule.open-extension-well-filtered» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1698 : TopologyByExample.SoberSpace (sp64) :=
  propLogic20 _ _ Shared03.fact343 («conditional_rule.open-extension-sober» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1699 : AlexandrovDiscrete (sp64) :=
  propLogic20 _ _ Shared03.fact314 («conditional_rule.open-extension-alexandrov» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1700 : TopologyByExample.ScottTopologySpace (sp64) :=
  propLogic20 _ _ Shared03.fact340 («conditional_rule.open-extension-scott» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1701 : TopologyByExample.BSpace (sp64) :=
  propLogic20 _ _ Shared03.fact315 («conditional_rule.open-extension-b-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1702 : TopologyByExample.CSpace (sp64) :=
  propLogic20 _ _ Shared03.fact319 («conditional_rule.open-extension-c-space» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1703 : TopologyByExample.CoreCompactSpace (sp64) :=
  propLogic20 _ _ Shared03.fact327 («conditional_rule.open-extension-core-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1704 : CompactSpace (sp64) :=
  propLogic5 _ («conditional_rule.open-extension-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1705 : LocallyCompactSpace (sp64) :=
  propLogic20 _ _ Shared03.fact326 («conditional_rule.open-extension-locally-compact» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1706 : PrespectralSpace (sp64) :=
  propLogic20 _ _ Shared03.fact324 («conditional_rule.open-extension-compact-open-basis» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1707 : TopologyByExample.CoherentSpace (sp64) :=
  propLogic20 _ _ Shared03.fact320 («conditional_rule.open-extension-coherent» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1708 : ¬(TopologicalSpace.NoetherianSpace (sp64)) :=
  propLogic17 _ _ Shared03.fact336 («conditional_rule.open-extension-noetherian» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1709 : ¬(ZeroDimensionalSpace (sp64)) :=
  have _h3704 : Nonempty TopologyByExample.KhalimskyLine := condition361
  propLogic25 _ («conditional_rule.open-extension-not-zero-dimensional» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1710 : ¬(Finite (sp64)) :=
  propLogic17 _ _ Shared03.fact330 («conditional_rule.open-extension-finite» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1711 : Countable (sp64) :=
  propLogic20 _ _ Shared03.fact328 («conditional_rule.open-extension-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1712 : FirstCountableTopology (sp64) :=
  propLogic20 _ _ Shared03.fact331 («conditional_rule.open-extension-first-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1713 : SecondCountableTopology (sp64) :=
  propLogic20 _ _ Shared03.fact341 («conditional_rule.open-extension-second-countable» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1714 : BaireSpace (sp64) :=
  propLogic20 _ _ Shared03.fact317 («conditional_rule.open-extension-baire» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1715 : T0Space (sp64) :=
  propLogic20 _ _ Shared03.fact342 («conditional_rule.open-extension-t0» (X := (TopologyByExample.KhalimskyLine)))
private theorem fact1716 : TopologyByExample.TDSpace (sp0) :=
  propLogic19 _ _ _ fact781 Shared03.fact246 («conditional_rule.sum-t-d» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1717 : ¬(T1Space (sp0)) :=
  propLogic22 _ _ _ fact784 («conditional_rule.sum-t1» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1718 : ¬(TopologyByExample.KCSpace (sp0)) :=
  propLogic22 _ _ _ fact785 («conditional_rule.sum-kc-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1719 : ¬(T2Space (sp0)) :=
  propLogic22 _ _ _ fact786 («conditional_rule.sum-t2» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1720 : ¬(TopologyByExample.DSpace (sp0)) :=
  propLogic22 _ _ _ fact787 («conditional_rule.sum-d-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1721 : ¬(TopologyByExample.WellFilteredSpace (sp0)) :=
  propLogic22 _ _ _ fact788 («conditional_rule.sum-well-filtered» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1722 : ¬(TopologyByExample.SoberSpace (sp0)) :=
  propLogic22 _ _ _ fact789 («conditional_rule.sum-sober» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1723 : ¬(AlexandrovDiscrete (sp0)) :=
  propLogic22 _ _ _ fact790 («conditional_rule.sum-alexandrov» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1724 : ¬(TopologyByExample.ScottTopologySpace (sp0)) :=
  propLogic22 _ _ _ fact791 («conditional_rule.sum-scott» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1725 : ¬(TopologyByExample.BSpace (sp0)) :=
  propLogic22 _ _ _ fact792 («conditional_rule.sum-b-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1726 : ¬(TopologyByExample.CSpace (sp0)) :=
  propLogic22 _ _ _ fact793 («conditional_rule.sum-c-space» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1727 : TopologyByExample.CoreCompactSpace (sp0) :=
  propLogic19 _ _ _ fact794 Shared03.fact232 («conditional_rule.sum-core-compact» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1728 : ¬(CompactSpace (sp0)) :=
  propLogic22 _ _ _ fact795 («conditional_rule.sum-compact» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1729 : ¬(LocallyCompactSpace (sp0)) :=
  propLogic15 _ _ _ Shared03.fact225 («conditional_rule.sum-locally-compact» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1730 : ¬(PrespectralSpace (sp0)) :=
  propLogic22 _ _ _ fact797 («conditional_rule.sum-compact-open-basis» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1731 : ¬(TopologyByExample.CoherentSpace (sp0)) :=
  propLogic22 _ _ _ fact798 («conditional_rule.sum-coherent» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1732 : ¬(TopologicalSpace.NoetherianSpace (sp0)) :=
  propLogic22 _ _ _ fact799 («conditional_rule.sum-noetherian» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1733 : ¬(ZeroDimensionalSpace (sp0)) :=
  propLogic22 _ _ _ fact800 («conditional_rule.sum-zero-dimensional» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1734 : ¬(Finite (sp0)) :=
  propLogic22 _ _ _ fact801 («conditional_rule.sum-finite» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1735 : ¬(Countable (sp0)) :=
  propLogic22 _ _ _ fact802 («conditional_rule.sum-countable» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1736 : ¬(FirstCountableTopology (sp0)) :=
  propLogic22 _ _ _ fact803 («conditional_rule.sum-first-countable» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1737 : ¬(SecondCountableTopology (sp0)) :=
  propLogic22 _ _ _ fact804 («conditional_rule.sum-second-countable» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1738 : BaireSpace (sp0) :=
  propLogic19 _ _ _ fact805 Shared03.fact224 («conditional_rule.sum-baire» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
private theorem fact1739 : T0Space (sp0) :=
  propLogic19 _ _ _ fact806 Shared03.fact248 («conditional_rule.sum-t0» (X := (sp5)) (Y := (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))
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
theorem witness28 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨Shared01.fact1311, Shared01.fact1317, fact27, fact29, Shared01.fact1305, fact31, fact33, fact36, fact38, fact49, fact51, Shared01.fact1303, fact53, fact57, fact58, fact60, fact65, fact66, fact69, fact74, fact79, fact82, fact84⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises28 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (10241 : Nat).testBit i.val) :=
  Core.mk_realises 10241 (dec_true Shared01.fact1311) (dec_false Shared01.fact1317) (dec_false fact27) (dec_false fact29) (dec_false Shared01.fact1305) (dec_false fact31) (dec_false fact33) (dec_false fact36) (dec_false fact38) (dec_false fact49) (dec_false fact51) (dec_true Shared01.fact1303) (dec_false fact53) (dec_true fact57) (dec_false fact58) (dec_false fact60) (dec_false fact65) (dec_false fact66) (dec_false fact69) (dec_false fact74) (dec_false fact79) (dec_false fact82) (dec_false fact84)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow28 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10241 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, Shared01.fact1315, realises28⟩
-- 00001000000101000000000: sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness29 : (¬(TopologyByExample.TDSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T1Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(T2Space ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(CompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (LocallyCompactSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(PrespectralSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Finite ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(Countable ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(FirstCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(SecondCountableTopology ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(BaireSpace ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared02.fact1424, Shared02.fact1428, fact87, fact89, Shared02.fact1410, Shared02.fact1430, Shared02.fact1423, Shared02.fact1381, Shared02.fact1419, Shared02.fact1383, Shared02.fact1385, Shared02.fact1400, Shared02.fact1393, fact91, Shared02.fact1396, Shared02.fact1388, Shared02.fact1417, fact93, Shared02.fact1412, Shared02.fact1406, Shared02.fact1414, Shared02.fact1421, fact95⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises29 : Core.studyRow ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) = (fun i ↦ (10256 : Nat).testBit i.val) :=
  Core.mk_realises 10256 (dec_false Shared02.fact1424) (dec_false Shared02.fact1428) (dec_false fact87) (dec_false fact89) (dec_true Shared02.fact1410) (dec_false Shared02.fact1430) (dec_false Shared02.fact1423) (dec_false Shared02.fact1381) (dec_false Shared02.fact1419) (dec_false Shared02.fact1383) (dec_false Shared02.fact1385) (dec_true Shared02.fact1400) (dec_false Shared02.fact1393) (dec_true fact91) (dec_false Shared02.fact1396) (dec_false Shared02.fact1388) (dec_false Shared02.fact1417) (dec_false fact93) (dec_false Shared02.fact1412) (dec_false Shared02.fact1406) (dec_false Shared02.fact1414) (dec_false Shared02.fact1421) (dec_false fact95)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow29 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10256 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))), inferInstance, Shared02.fact1427, realises29⟩
-- 11001000000101000000000: product(line-two-origins, almost-disjoint-noetherian-nat)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness31 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) := ⟨fact96, fact97, fact86, fact88, Shared02.fact1409, Shared02.fact1429, Shared02.fact1422, Shared02.fact1380, Shared02.fact1418, Shared02.fact1382, Shared02.fact1384, Shared02.fact1399, Shared02.fact1392, fact90, Shared02.fact1395, Shared02.fact1387, Shared02.fact1416, fact92, Shared02.fact1411, Shared02.fact1405, Shared02.fact1413, Shared02.fact1420, fact94⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises31 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)) = (fun i ↦ (10259 : Nat).testBit i.val) :=
  Core.mk_realises 10259 (dec_true fact96) (dec_true fact97) (dec_false fact86) (dec_false fact88) (dec_true Shared02.fact1409) (dec_false Shared02.fact1429) (dec_false Shared02.fact1422) (dec_false Shared02.fact1380) (dec_false Shared02.fact1418) (dec_false Shared02.fact1382) (dec_false Shared02.fact1384) (dec_true Shared02.fact1399) (dec_false Shared02.fact1392) (dec_true fact90) (dec_false Shared02.fact1395) (dec_false Shared02.fact1387) (dec_false Shared02.fact1416) (dec_false fact92) (dec_false Shared02.fact1411) (dec_false Shared02.fact1405) (dec_false Shared02.fact1413) (dec_false Shared02.fact1420) (dec_false fact94)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow31 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (10259 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)), inferInstance, Shared02.fact1426, realises31⟩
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
-- 11001000000101000000100: sum(long-ray, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness231 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact140, fact141, fact142, fact143, fact144, fact145, fact146, fact147, fact148, fact149, fact150, fact151, fact152, fact153, fact154, fact155, fact156, fact157, fact158, fact159, fact160, fact161, fact162⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises231 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  Core.mk_realises 1058835 (dec_true fact140) (dec_true fact141) (dec_false fact142) (dec_false fact143) (dec_true fact144) (dec_false fact145) (dec_false fact146) (dec_false fact147) (dec_false fact148) (dec_false fact149) (dec_false fact150) (dec_true fact151) (dec_false fact152) (dec_true fact153) (dec_false fact154) (dec_false fact155) (dec_false fact156) (dec_false fact157) (dec_false fact158) (dec_false fact159) (dec_true fact160) (dec_false fact161) (dec_false fact162)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow231 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1058835 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact163, realises231⟩
-- 00001000000101010000100: sum(long-ray, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness281 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact164, fact165, fact166, fact167, fact168, fact169, fact170, fact171, fact172, fact173, fact174, fact175, fact176, fact177, fact178, fact179, fact180, fact181, fact182, fact183, fact184, fact185, fact186⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises281 : Core.studyRow ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  Core.mk_realises 1091600 (dec_false fact164) (dec_false fact165) (dec_false fact166) (dec_false fact167) (dec_true fact168) (dec_false fact169) (dec_false fact170) (dec_false fact171) (dec_false fact172) (dec_false fact173) (dec_false fact174) (dec_true fact175) (dec_false fact176) (dec_true fact177) (dec_false fact178) (dec_true fact179) (dec_false fact180) (dec_false fact181) (dec_false fact182) (dec_false fact183) (dec_true fact184) (dec_false fact185) (dec_false fact186)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow281 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091600 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact187, realises281⟩
-- 10001000000101010000100: sum(long-ray, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness282 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact188, fact189, fact190, fact191, fact192, fact193, fact194, fact195, fact196, fact197, fact198, fact199, fact200, fact201, fact202, fact203, fact204, fact205, fact206, fact207, fact208, fact209, fact210⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises282 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  Core.mk_realises 1091601 (dec_true fact188) (dec_false fact189) (dec_false fact190) (dec_false fact191) (dec_true fact192) (dec_false fact193) (dec_false fact194) (dec_false fact195) (dec_false fact196) (dec_false fact197) (dec_false fact198) (dec_true fact199) (dec_false fact200) (dec_true fact201) (dec_false fact202) (dec_true fact203) (dec_false fact204) (dec_false fact205) (dec_false fact206) (dec_false fact207) (dec_true fact208) (dec_false fact209) (dec_false fact210)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow282 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091601 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact211, realises282⟩
-- 11001000000101010000100: sum(long-ray, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness283 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact212, fact213, fact214, fact215, fact216, fact217, fact218, fact219, fact220, fact221, fact222, fact223, fact224, fact225, fact226, fact227, fact228, fact229, fact230, fact231, fact232, fact233, fact234⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises283 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  Core.mk_realises 1091603 (dec_true fact212) (dec_true fact213) (dec_false fact214) (dec_false fact215) (dec_true fact216) (dec_false fact217) (dec_false fact218) (dec_false fact219) (dec_false fact220) (dec_false fact221) (dec_false fact222) (dec_true fact223) (dec_false fact224) (dec_true fact225) (dec_false fact226) (dec_true fact227) (dec_false fact228) (dec_false fact229) (dec_false fact230) (dec_false fact231) (dec_true fact232) (dec_false fact233) (dec_false fact234)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow283 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1091603 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)), inferInstance, fact235, realises283⟩
-- 10001000000111010000100: open-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness290 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) := ⟨fact236, fact239, fact240, fact241, fact242, fact243, fact244, fact245, fact246, fact247, fact248, fact249, fact250, fact251, fact252, fact253, fact254, fact255, fact256, fact257, fact258, fact259, fact260⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises290 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  Core.mk_realises 1095697 (dec_true fact236) (dec_false fact239) (dec_false fact240) (dec_false fact241) (dec_true fact242) (dec_false fact243) (dec_false fact244) (dec_false fact245) (dec_false fact246) (dec_false fact247) (dec_false fact248) (dec_true fact249) (dec_true fact250) (dec_true fact251) (dec_false fact252) (dec_true fact253) (dec_false fact254) (dec_false fact255) (dec_false fact256) (dec_false fact257) (dec_true fact258) (dec_false fact259) (dec_false fact260)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow290 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (1095697 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact261, realises290⟩
-- 10000000000101000000110: product(line-two-origins, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness340 : (TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨Shared01.fact1310, Shared01.fact1316, fact26, fact28, Shared01.fact1304, fact30, fact32, fact262, fact263, fact264, fact265, Shared01.fact1302, fact52, fact56, fact266, fact59, fact267, fact268, fact269, fact270, fact272, fact274, fact83⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises340 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  Core.mk_realises 3155969 (dec_true Shared01.fact1310) (dec_false Shared01.fact1316) (dec_false fact26) (dec_false fact28) (dec_false Shared01.fact1304) (dec_false fact30) (dec_false fact32) (dec_false fact262) (dec_false fact263) (dec_false fact264) (dec_false fact265) (dec_true Shared01.fact1302) (dec_false fact52) (dec_true fact56) (dec_false fact266) (dec_false fact59) (dec_false fact267) (dec_false fact268) (dec_false fact269) (dec_false fact270) (dec_true fact272) (dec_true fact274) (dec_false fact83)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow340 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155969 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)), inferInstance, Shared01.fact1314, realises340⟩
-- 00001000000101000000110: sum(line-two-origins, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness341 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact275, fact276, fact277, fact278, fact279, fact280, fact281, fact282, fact283, fact284, fact285, fact286, fact287, fact288, fact289, fact290, fact291, fact292, fact293, fact294, fact295, fact296, fact297⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises341 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  Core.mk_realises 3155984 (dec_false fact275) (dec_false fact276) (dec_false fact277) (dec_false fact278) (dec_true fact279) (dec_false fact280) (dec_false fact281) (dec_false fact282) (dec_false fact283) (dec_false fact284) (dec_false fact285) (dec_true fact286) (dec_false fact287) (dec_true fact288) (dec_false fact289) (dec_false fact290) (dec_false fact291) (dec_false fact292) (dec_false fact293) (dec_false fact294) (dec_true fact295) (dec_true fact296) (dec_false fact297)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow341 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3155984 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact298, realises341⟩
-- 00000000000101100000110: sum(nat-top-scott, sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness355 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact299, fact300, fact301, fact302, fact304, fact306, fact308, fact309, fact311, fact313, fact315, fact317, fact319, fact321, fact323, fact325, fact327, fact328, fact329, fact331, fact333, fact335, fact337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises355 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  Core.mk_realises 3172352 (dec_false fact299) (dec_false fact300) (dec_false fact301) (dec_false fact302) (dec_false fact304) (dec_false fact306) (dec_false fact308) (dec_false fact309) (dec_false fact311) (dec_false fact313) (dec_false fact315) (dec_true fact317) (dec_false fact319) (dec_true fact321) (dec_true fact323) (dec_false fact325) (dec_false fact327) (dec_false fact328) (dec_false fact329) (dec_false fact331) (dec_true fact333) (dec_true fact335) (dec_false fact337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow355 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172352 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact339, realises355⟩
-- 10000000000101100000110: sum(khalimsky-line, product(cantor-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness356 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))))) := ⟨fact340, fact341, fact342, fact343, fact303, fact305, fact307, fact344, fact310, fact312, fact314, fact316, fact318, fact320, fact322, fact324, fact326, fact345, fact346, fact330, fact332, fact334, fact336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises356 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  Core.mk_realises 3172353 (dec_true fact340) (dec_false fact341) (dec_false fact342) (dec_false fact343) (dec_false fact303) (dec_false fact305) (dec_false fact307) (dec_false fact344) (dec_false fact310) (dec_false fact312) (dec_false fact314) (dec_true fact316) (dec_false fact318) (dec_true fact320) (dec_true fact322) (dec_false fact324) (dec_false fact326) (dec_false fact345) (dec_false fact346) (dec_false fact330) (dec_true fact332) (dec_true fact334) (dec_false fact336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow356 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((TopologyByExample.CantorTwoOriginsSpace) × (TopologyByExample.NatUpperSpace))), inferInstance, fact338, realises356⟩
-- 00001000000101100000110: sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness357 : (¬(TopologyByExample.TDSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact347, fact348, fact349, fact350, fact352, fact353, fact354, fact355, fact356, fact357, fact358, fact360, fact364, fact366, fact368, fact370, fact372, fact373, fact374, fact376, fact378, fact380, fact381⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises357 : Core.studyRow (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  Core.mk_realises 3172368 (dec_false fact347) (dec_false fact348) (dec_false fact349) (dec_false fact350) (dec_true fact352) (dec_false fact353) (dec_false fact354) (dec_false fact355) (dec_false fact356) (dec_false fact357) (dec_false fact358) (dec_true fact360) (dec_false fact364) (dec_true fact366) (dec_true fact368) (dec_false fact370) (dec_false fact372) (dec_false fact373) (dec_false fact374) (dec_false fact376) (dec_true fact378) (dec_true fact380) (dec_false fact381)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow357 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172368 : Nat).testBit i.val) :=
  ⟨(((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact383, realises357⟩
-- 10001000000101100000110: sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness358 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact384, fact385, fact386, fact387, fact388, fact389, fact390, fact391, fact392, fact393, fact394, fact395, fact396, fact397, fact398, fact399, fact400, fact401, fact402, fact403, fact404, fact405, fact406⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises358 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  Core.mk_realises 3172369 (dec_true fact384) (dec_false fact385) (dec_false fact386) (dec_false fact387) (dec_true fact388) (dec_false fact389) (dec_false fact390) (dec_false fact391) (dec_false fact392) (dec_false fact393) (dec_false fact394) (dec_true fact395) (dec_false fact396) (dec_true fact397) (dec_true fact398) (dec_false fact399) (dec_false fact400) (dec_false fact401) (dec_false fact402) (dec_false fact403) (dec_true fact404) (dec_true fact405) (dec_false fact406)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow358 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3172369 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact407, realises358⟩
-- 10000000000000010000110: sum(k-topology, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness372 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact408, fact409, fact410, fact411, fact412, fact413, fact414, fact415, fact416, fact417, fact418, fact419, fact420, fact421, fact422, fact423, fact424, fact425, fact426, fact427, fact428, fact429, fact430⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises372 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  Core.mk_realises 3178497 (dec_true fact408) (dec_false fact409) (dec_false fact410) (dec_false fact411) (dec_false fact412) (dec_false fact413) (dec_false fact414) (dec_false fact415) (dec_false fact416) (dec_false fact417) (dec_false fact418) (dec_false fact419) (dec_false fact420) (dec_false fact421) (dec_false fact422) (dec_true fact423) (dec_false fact424) (dec_false fact425) (dec_false fact426) (dec_false fact427) (dec_true fact428) (dec_true fact429) (dec_false fact430)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow372 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178497 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, fact431, realises372⟩
-- 00001000000000010000110: sum(k-topology, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness373 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact432, fact433, fact434, fact435, fact436, fact437, fact438, fact439, fact440, fact441, fact442, fact443, fact444, fact445, fact446, fact447, fact448, fact449, fact450, fact451, fact452, fact453, fact454⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises373 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  Core.mk_realises 3178512 (dec_false fact432) (dec_false fact433) (dec_false fact434) (dec_false fact435) (dec_true fact436) (dec_false fact437) (dec_false fact438) (dec_false fact439) (dec_false fact440) (dec_false fact441) (dec_false fact442) (dec_false fact443) (dec_false fact444) (dec_false fact445) (dec_false fact446) (dec_true fact447) (dec_false fact448) (dec_false fact449) (dec_false fact450) (dec_false fact451) (dec_true fact452) (dec_true fact453) (dec_false fact454)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow373 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178512 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact455, realises373⟩
-- 10001000000000010000110: sum(k-topology, open-extension(cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness374 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))))) := ⟨fact456, fact457, fact458, fact459, fact460, fact461, fact462, fact463, fact464, fact465, fact466, fact467, fact468, fact469, fact470, fact471, fact472, fact473, fact474, fact475, fact476, fact477, fact478⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises374 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))) = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  Core.mk_realises 3178513 (dec_true fact456) (dec_false fact457) (dec_false fact458) (dec_false fact459) (dec_true fact460) (dec_false fact461) (dec_false fact462) (dec_false fact463) (dec_false fact464) (dec_false fact465) (dec_false fact466) (dec_false fact467) (dec_false fact468) (dec_false fact469) (dec_false fact470) (dec_true fact471) (dec_false fact472) (dec_false fact473) (dec_false fact474) (dec_false fact475) (dec_true fact476) (dec_true fact477) (dec_false fact478)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow374 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178513 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.OpenExtension (CofiniteTopology ℕ))), inferInstance, fact479, realises374⟩
-- 11001000000000010000110: sum(k-topology, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness375 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (T1Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)))) := ⟨Shared01.fact1290, fact480, fact481, fact482, Shared01.fact1278, Shared01.fact1293, Shared01.fact1288, Shared01.fact1253, Shared01.fact1286, Shared01.fact1254, Shared01.fact1256, Shared01.fact1272, Shared01.fact1264, Shared01.fact1283, Shared01.fact1269, Shared01.fact1260, Shared01.fact1285, fact483, Shared01.fact1279, Shared01.fact1276, Shared01.fact1282, Shared01.fact1287, Shared01.fact1255⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises375 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  Core.mk_realises 3178515 (dec_true Shared01.fact1290) (dec_true fact480) (dec_false fact481) (dec_false fact482) (dec_true Shared01.fact1278) (dec_false Shared01.fact1293) (dec_false Shared01.fact1288) (dec_false Shared01.fact1253) (dec_false Shared01.fact1286) (dec_false Shared01.fact1254) (dec_false Shared01.fact1256) (dec_false Shared01.fact1272) (dec_false Shared01.fact1264) (dec_false Shared01.fact1283) (dec_false Shared01.fact1269) (dec_true Shared01.fact1260) (dec_false Shared01.fact1285) (dec_false fact483) (dec_false Shared01.fact1279) (dec_false Shared01.fact1276) (dec_true Shared01.fact1282) (dec_true Shared01.fact1287) (dec_false Shared01.fact1255)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow375 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3178515 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (CofiniteTopology ℕ)), inferInstance, Shared01.fact1292, realises375⟩
-- 10000000000010010000110: open-extension(sum(k-topology, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness381 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact484, fact486, fact487, fact488, fact489, fact490, fact491, fact492, fact493, fact494, fact495, fact496, fact497, fact498, fact499, fact500, fact501, fact502, fact503, fact504, fact505, fact506, fact507⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises381 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  Core.mk_realises 3182593 (dec_true fact484) (dec_false fact486) (dec_false fact487) (dec_false fact488) (dec_false fact489) (dec_false fact490) (dec_false fact491) (dec_false fact492) (dec_false fact493) (dec_false fact494) (dec_false fact495) (dec_false fact496) (dec_true fact497) (dec_false fact498) (dec_false fact499) (dec_true fact500) (dec_false fact501) (dec_false fact502) (dec_false fact503) (dec_false fact504) (dec_true fact505) (dec_true fact506) (dec_false fact507)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow381 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182593 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact508, realises381⟩
-- 00001000000010010000110: open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness382 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact509, fact514, fact515, fact516, fact517, fact518, fact519, fact520, fact521, fact522, fact523, fact524, fact525, fact526, fact527, fact528, fact529, fact530, fact531, fact532, fact533, fact534, fact535⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises382 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  Core.mk_realises 3182608 (dec_false fact509) (dec_false fact514) (dec_false fact515) (dec_false fact516) (dec_true fact517) (dec_false fact518) (dec_false fact519) (dec_false fact520) (dec_false fact521) (dec_false fact522) (dec_false fact523) (dec_false fact524) (dec_true fact525) (dec_false fact526) (dec_false fact527) (dec_true fact528) (dec_false fact529) (dec_false fact530) (dec_false fact531) (dec_false fact532) (dec_true fact533) (dec_true fact534) (dec_false fact535)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow382 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3182608 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact536, realises382⟩
-- 11111110000000010001110: kirch-space
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness461 : (TopologyByExample.TDSpace TopologyByExample.KirchSpace) ∧ (T1Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.KCSpace TopologyByExample.KirchSpace) ∧ (T2Space TopologyByExample.KirchSpace) ∧ (TopologyByExample.DSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KirchSpace) ∧ (TopologyByExample.SoberSpace TopologyByExample.KirchSpace) ∧ (¬(AlexandrovDiscrete TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.KirchSpace)) ∧ (¬(TopologyByExample.CoreCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(CompactSpace TopologyByExample.KirchSpace)) ∧ (¬(LocallyCompactSpace TopologyByExample.KirchSpace)) ∧ (¬(PrespectralSpace TopologyByExample.KirchSpace)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KirchSpace) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KirchSpace)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KirchSpace)) ∧ (¬(Finite TopologyByExample.KirchSpace)) ∧ (Countable TopologyByExample.KirchSpace) ∧ (FirstCountableTopology TopologyByExample.KirchSpace) ∧ (SecondCountableTopology TopologyByExample.KirchSpace) ∧ (¬(BaireSpace TopologyByExample.KirchSpace)) := ⟨fact100, fact99, fact103, fact98, fact106, fact108, fact110, fact540, fact544, fact546, fact545, fact547, fact549, fact543, fact550, fact120, fact551, fact126, fact553, fact129, fact541, fact554, fact136⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises461 : Core.studyRow (TopologyByExample.KirchSpace) = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  Core.mk_realises 3702911 (dec_true fact100) (dec_true fact99) (dec_true fact103) (dec_true fact98) (dec_true fact106) (dec_true fact108) (dec_true fact110) (dec_false fact540) (dec_false fact544) (dec_false fact546) (dec_false fact545) (dec_false fact547) (dec_false fact549) (dec_false fact543) (dec_false fact550) (dec_true fact120) (dec_false fact551) (dec_false fact126) (dec_false fact553) (dec_true fact129) (dec_true fact541) (dec_true fact554) (dec_false fact136)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow461 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3702911 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KirchSpace), inferInstance, fact138, realises461⟩
-- 00000000000101110001110: sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness468 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact555, fact556, fact557, fact558, fact560, fact562, fact564, fact565, fact567, fact569, fact571, fact573, fact575, fact577, fact579, fact581, fact583, fact584, fact585, fact587, fact589, fact591, fact593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises468 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  Core.mk_realises 3729408 (dec_false fact555) (dec_false fact556) (dec_false fact557) (dec_false fact558) (dec_false fact560) (dec_false fact562) (dec_false fact564) (dec_false fact565) (dec_false fact567) (dec_false fact569) (dec_false fact571) (dec_true fact573) (dec_false fact575) (dec_true fact577) (dec_true fact579) (dec_true fact581) (dec_false fact583) (dec_false fact584) (dec_false fact585) (dec_true fact587) (dec_true fact589) (dec_true fact591) (dec_false fact593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow468 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729408 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact595, realises468⟩
-- 10000000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness469 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact596, fact597, fact598, fact599, fact559, fact561, fact563, fact600, fact566, fact568, fact570, fact572, fact574, fact576, fact578, fact580, fact582, fact601, fact602, fact586, fact588, fact590, fact592⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises469 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  Core.mk_realises 3729409 (dec_true fact596) (dec_false fact597) (dec_false fact598) (dec_false fact599) (dec_false fact559) (dec_false fact561) (dec_false fact563) (dec_false fact600) (dec_false fact566) (dec_false fact568) (dec_false fact570) (dec_true fact572) (dec_false fact574) (dec_true fact576) (dec_true fact578) (dec_true fact580) (dec_false fact582) (dec_false fact601) (dec_false fact602) (dec_true fact586) (dec_true fact588) (dec_true fact590) (dec_false fact592)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow469 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729409 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))), inferInstance, fact594, realises469⟩
-- 00001000000101110001110: sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness470 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact603, fact604, fact605, fact606, fact607, fact608, fact609, fact610, fact611, fact612, fact613, fact614, fact615, fact616, fact617, fact618, fact619, fact620, fact621, fact622, fact623, fact624, fact625⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises470 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  Core.mk_realises 3729424 (dec_false fact603) (dec_false fact604) (dec_false fact605) (dec_false fact606) (dec_true fact607) (dec_false fact608) (dec_false fact609) (dec_false fact610) (dec_false fact611) (dec_false fact612) (dec_false fact613) (dec_true fact614) (dec_false fact615) (dec_true fact616) (dec_true fact617) (dec_true fact618) (dec_false fact619) (dec_false fact620) (dec_false fact621) (dec_true fact622) (dec_true fact623) (dec_true fact624) (dec_false fact625)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow470 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729424 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact626, realises470⟩
-- 10001000000101110001110: sum(khalimsky-line, cofinite-naturals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness471 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact627, fact628, fact629, fact630, fact631, fact632, fact633, fact634, fact635, fact636, fact637, fact638, fact639, fact640, fact641, fact642, fact643, fact644, fact645, fact646, fact647, fact648, fact649⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises471 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)) = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  Core.mk_realises 3729425 (dec_true fact627) (dec_false fact628) (dec_false fact629) (dec_false fact630) (dec_true fact631) (dec_false fact632) (dec_false fact633) (dec_false fact634) (dec_false fact635) (dec_false fact636) (dec_false fact637) (dec_true fact638) (dec_false fact639) (dec_true fact640) (dec_true fact641) (dec_true fact642) (dec_false fact643) (dec_false fact644) (dec_false fact645) (dec_true fact646) (dec_true fact647) (dec_true fact648) (dec_false fact649)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow471 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3729425 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)), inferInstance, fact650, realises471⟩
-- 00000000111101110001110: sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness476 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact651, fact652, fact653, fact654, fact655, fact656, fact657, fact658, fact659, fact661, fact663, fact664, fact665, fact666, fact667, fact669, fact670, fact671, fact672, fact674, fact675, fact676, fact677⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises476 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  Core.mk_realises 3731200 (dec_false fact651) (dec_false fact652) (dec_false fact653) (dec_false fact654) (dec_false fact655) (dec_false fact656) (dec_false fact657) (dec_false fact658) (dec_true fact659) (dec_true fact661) (dec_true fact663) (dec_true fact664) (dec_false fact665) (dec_true fact666) (dec_true fact667) (dec_true fact669) (dec_false fact670) (dec_false fact671) (dec_false fact672) (dec_true fact674) (dec_true fact675) (dec_true fact676) (dec_false fact677)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow476 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731200 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact678, realises476⟩
-- 10000001111101110001110: sum(khalimsky-line, nat-upper-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness477 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (Countable ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) ∧ (¬(BaireSpace ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) := ⟨fact679, Shared00.fact1232, Shared00.fact1212, Shared00.fact1237, Shared00.fact1202, Shared00.fact1238, Shared00.fact1224, fact680, Shared00.fact1220, fact660, fact662, Shared00.fact1201, Shared00.fact1194, Shared00.fact1213, Shared00.fact1198, fact668, Shared00.fact1215, Shared00.fact1239, Shared00.fact1204, fact673, Shared00.fact1206, Shared00.fact1223, Shared00.fact1190⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises477 : Core.studyRow ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)) = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  Core.mk_realises 3731329 (dec_true fact679) (dec_false Shared00.fact1232) (dec_false Shared00.fact1212) (dec_false Shared00.fact1237) (dec_false Shared00.fact1202) (dec_false Shared00.fact1238) (dec_false Shared00.fact1224) (dec_true fact680) (dec_true Shared00.fact1220) (dec_true fact660) (dec_true fact662) (dec_true Shared00.fact1201) (dec_false Shared00.fact1194) (dec_true Shared00.fact1213) (dec_true Shared00.fact1198) (dec_true fact668) (dec_false Shared00.fact1215) (dec_false Shared00.fact1239) (dec_false Shared00.fact1204) (dec_true fact673) (dec_true Shared00.fact1206) (dec_true Shared00.fact1223) (dec_false Shared00.fact1190)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow477 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3731329 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)), inferInstance, Shared00.fact1227, realises477⟩
-- 00001000000111110001110: open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness480 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact681, fact683, fact684, fact685, fact686, fact687, fact688, fact689, fact690, fact691, fact692, fact693, fact694, fact695, fact696, fact697, fact698, fact699, fact700, fact701, fact702, fact703, fact704⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises480 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  Core.mk_realises 3733520 (dec_false fact681) (dec_false fact683) (dec_false fact684) (dec_false fact685) (dec_true fact686) (dec_false fact687) (dec_false fact688) (dec_false fact689) (dec_false fact690) (dec_false fact691) (dec_false fact692) (dec_true fact693) (dec_true fact694) (dec_true fact695) (dec_true fact696) (dec_true fact697) (dec_false fact698) (dec_false fact699) (dec_false fact700) (dec_true fact701) (dec_true fact702) (dec_true fact703) (dec_false fact704)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow480 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733520 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact705, realises480⟩
-- 10001000000111110001110: open-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness481 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact706, fact708, fact709, fact710, fact711, fact712, fact713, fact714, fact715, fact716, fact717, fact718, fact719, fact720, fact721, fact722, fact723, fact724, fact725, fact726, fact727, fact728, fact729⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises481 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  Core.mk_realises 3733521 (dec_true fact706) (dec_false fact708) (dec_false fact709) (dec_false fact710) (dec_true fact711) (dec_false fact712) (dec_false fact713) (dec_false fact714) (dec_false fact715) (dec_false fact716) (dec_false fact717) (dec_true fact718) (dec_true fact719) (dec_true fact720) (dec_true fact721) (dec_true fact722) (dec_false fact723) (dec_false fact724) (dec_false fact725) (dec_true fact726) (dec_true fact727) (dec_true fact728) (dec_false fact729)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow481 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3733521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact730, realises481⟩
-- 00000000111111110001110: open-extension(sum(nat-top-scott, sum(khalimsky-line, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness486 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))))) := ⟨fact731, fact733, fact734, fact735, fact736, fact737, fact738, fact739, fact740, fact741, fact742, fact743, fact744, fact745, fact746, fact747, fact748, fact749, fact750, fact751, fact752, fact753, fact754⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises486 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  Core.mk_realises 3735296 (dec_false fact731) (dec_false fact733) (dec_false fact734) (dec_false fact735) (dec_false fact736) (dec_false fact737) (dec_false fact738) (dec_false fact739) (dec_true fact740) (dec_true fact741) (dec_true fact742) (dec_true fact743) (dec_true fact744) (dec_true fact745) (dec_true fact746) (dec_true fact747) (dec_false fact748) (dec_false fact749) (dec_false fact750) (dec_true fact751) (dec_true fact752) (dec_true fact753) (dec_false fact754)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow486 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735296 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))), inferInstance, fact755, realises486⟩
-- 10000001111111110001110: open-extension(sum(khalimsky-line, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness487 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace)))) ∧ (¬(BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))))) := ⟨fact756, fact758, fact759, fact760, fact761, fact762, fact763, fact764, fact765, fact766, fact767, fact768, fact769, fact770, fact771, fact772, fact773, fact774, fact775, fact776, fact777, fact778, fact779⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises487 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))) = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  Core.mk_realises 3735425 (dec_true fact756) (dec_false fact758) (dec_false fact759) (dec_false fact760) (dec_false fact761) (dec_false fact762) (dec_false fact763) (dec_true fact764) (dec_true fact765) (dec_true fact766) (dec_true fact767) (dec_true fact768) (dec_true fact769) (dec_true fact770) (dec_true fact771) (dec_true fact772) (dec_false fact773) (dec_false fact774) (dec_false fact775) (dec_true fact776) (dec_true fact777) (dec_true fact778) (dec_false fact779)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow487 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (3735425 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (TopologyByExample.NatUpperSpace))), inferInstance, fact780, realises487⟩
-- 10000000000101000000001: closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness527 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) := ⟨fact781, fact784, fact785, fact786, fact787, fact788, fact789, fact790, fact791, fact792, fact793, fact794, fact795, fact796, fact797, fact798, fact799, fact800, fact801, fact802, fact803, fact804, fact805⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises527 : Core.studyRow (TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  Core.mk_realises 4204545 (dec_true fact781) (dec_false fact784) (dec_false fact785) (dec_false fact786) (dec_false fact787) (dec_false fact788) (dec_false fact789) (dec_false fact790) (dec_false fact791) (dec_false fact792) (dec_false fact793) (dec_true fact794) (dec_false fact795) (dec_true fact796) (dec_false fact797) (dec_false fact798) (dec_false fact799) (dec_false fact800) (dec_false fact801) (dec_false fact802) (dec_false fact803) (dec_false fact804) (dec_true fact805)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow527 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204545 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact806, realises527⟩
-- 00001000000101000000001: closed-extension(sum(spec-reals, product(line-two-origins, almost-disjoint-noetherian-nat)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness528 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat))))) := ⟨Shared01.fact446, Shared01.fact451, Shared01.fact430, Shared01.fact452, Shared01.fact421, Shared01.fact455, Shared01.fact443, Shared01.fact375, Shared01.fact437, Shared01.fact378, Shared01.fact382, Shared01.fact405, Shared01.fact392, fact807, Shared01.fact396, Shared01.fact386, Shared01.fact434, Shared01.fact456, Shared01.fact424, Shared01.fact412, Shared01.fact427, Shared01.fact440, Shared01.fact379⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises528 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))) = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  Core.mk_realises 4204560 (dec_false Shared01.fact446) (dec_false Shared01.fact451) (dec_false Shared01.fact430) (dec_false Shared01.fact452) (dec_true Shared01.fact421) (dec_false Shared01.fact455) (dec_false Shared01.fact443) (dec_false Shared01.fact375) (dec_false Shared01.fact437) (dec_false Shared01.fact378) (dec_false Shared01.fact382) (dec_true Shared01.fact405) (dec_false Shared01.fact392) (dec_true fact807) (dec_false Shared01.fact396) (dec_false Shared01.fact386) (dec_false Shared01.fact434) (dec_false Shared01.fact456) (dec_false Shared01.fact424) (dec_false Shared01.fact412) (dec_false Shared01.fact427) (dec_false Shared01.fact440) (dec_true Shared01.fact379)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow528 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204560 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.SpecRealSpace) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.AlmostDisjointNoetherianNat)))), inferInstance, Shared01.fact450, realises528⟩
-- 00001110000101000000001: product(line-two-origins, spec-reals)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness531 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace))) := ⟨fact809, fact810, fact811, fact812, fact813, fact814, fact815, fact816, fact817, fact818, fact819, fact820, fact821, fact822, fact823, fact824, fact825, fact826, fact827, fact828, fact829, fact830, fact831⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises531 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)) = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  Core.mk_realises 4204656 (dec_false fact809) (dec_false fact810) (dec_false fact811) (dec_false fact812) (dec_true fact813) (dec_true fact814) (dec_true fact815) (dec_false fact816) (dec_false fact817) (dec_false fact818) (dec_false fact819) (dec_true fact820) (dec_false fact821) (dec_true fact822) (dec_false fact823) (dec_false fact824) (dec_false fact825) (dec_false fact826) (dec_false fact827) (dec_false fact828) (dec_false fact829) (dec_false fact830) (dec_true fact831)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow531 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4204656 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.SpecRealSpace)), inferInstance, fact832, realises531⟩
-- 10001110000111000000001: product(long-circle, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness545 : (TopologyByExample.TDSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (CompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (LocallyCompactSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(FirstCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(SecondCountableTopology ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact833, fact835, fact836, fact837, fact839, fact841, fact842, fact843, fact844, fact845, fact846, fact847, fact849, fact850, fact851, fact852, fact853, fact854, fact855, fact856, fact857, fact858, fact861⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises545 : Core.studyRow ((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  Core.mk_realises 4208753 (dec_true fact833) (dec_false fact835) (dec_false fact836) (dec_false fact837) (dec_true fact839) (dec_true fact841) (dec_true fact842) (dec_false fact843) (dec_false fact844) (dec_false fact845) (dec_false fact846) (dec_true fact847) (dec_true fact849) (dec_true fact850) (dec_false fact851) (dec_false fact852) (dec_false fact853) (dec_false fact854) (dec_false fact855) (dec_false fact856) (dec_false fact857) (dec_false fact858) (dec_true fact861)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow545 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4208753 : Nat).testBit i.val) :=
  ⟨((OnePoint TopologyByExample.OpenLongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact862, realises545⟩
-- 10001110000111010000001: open-extension(long-circle)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness628 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(FirstCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay))) := ⟨fact863, fact864, fact865, fact866, fact867, fact868, fact869, fact870, fact871, fact872, fact873, fact874, fact875, fact876, fact877, fact879, fact880, fact881, fact882, fact883, fact884, fact885, fact886⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises628 : Core.studyRow (TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)) = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  Core.mk_realises 4241521 (dec_true fact863) (dec_false fact864) (dec_false fact865) (dec_false fact866) (dec_true fact867) (dec_true fact868) (dec_true fact869) (dec_false fact870) (dec_false fact871) (dec_false fact872) (dec_false fact873) (dec_true fact874) (dec_true fact875) (dec_true fact876) (dec_false fact877) (dec_true fact879) (dec_false fact880) (dec_false fact881) (dec_false fact882) (dec_false fact883) (dec_false fact884) (dec_false fact885) (dec_true fact886)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow628 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241521 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (OnePoint TopologyByExample.OpenLongRay)), inferInstance, fact887, realises628⟩
-- 11111110000111010000001: long-circle
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness629 : (TopologyByExample.TDSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T1Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.KCSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (T2Space (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.DSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.WellFilteredSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (TopologyByExample.SoberSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(AlexandrovDiscrete (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.ScottTopologySpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.BSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(TopologyByExample.CSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoreCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (CompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (LocallyCompactSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(PrespectralSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (TopologyByExample.CoherentSpace (OnePoint TopologyByExample.OpenLongRay)) ∧ (¬(TopologicalSpace.NoetherianSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(ZeroDimensionalSpace (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Finite (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(Countable (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(FirstCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (¬(SecondCountableTopology (OnePoint TopologyByExample.OpenLongRay))) ∧ (BaireSpace (OnePoint TopologyByExample.OpenLongRay)) := ⟨Shared01.fact1308, Shared01.fact1307, fact40, fact888, fact838, fact840, fact54, fact35, fact37, fact48, fact50, Shared01.fact1301, fact848, fact55, fact47, fact878, fact64, fact46, fact68, fact73, fact78, fact81, fact860⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises629 : Core.studyRow (OnePoint TopologyByExample.OpenLongRay) = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  Core.mk_realises 4241535 (dec_true Shared01.fact1308) (dec_true Shared01.fact1307) (dec_true fact40) (dec_true fact888) (dec_true fact838) (dec_true fact840) (dec_true fact54) (dec_false fact35) (dec_false fact37) (dec_false fact48) (dec_false fact50) (dec_true Shared01.fact1301) (dec_true fact848) (dec_true fact55) (dec_false fact47) (dec_true fact878) (dec_false fact64) (dec_false fact46) (dec_false fact68) (dec_false fact73) (dec_false fact78) (dec_false fact81) (dec_true fact860)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow629 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4241535 : Nat).testBit i.val) :=
  ⟨(OnePoint TopologyByExample.OpenLongRay), inferInstance, Shared01.fact1313, realises629⟩
-- 10001000000101000000101: closed-extension(sum(long-ray, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness759 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact889, fact891, fact892, fact893, fact894, fact895, fact896, fact897, fact898, fact899, fact900, fact901, fact902, fact903, fact904, fact905, fact906, fact907, fact908, fact909, fact910, fact911, fact912⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises759 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  Core.mk_realises 5253137 (dec_true fact889) (dec_false fact891) (dec_false fact892) (dec_false fact893) (dec_true fact894) (dec_false fact895) (dec_false fact896) (dec_false fact897) (dec_false fact898) (dec_false fact899) (dec_false fact900) (dec_true fact901) (dec_false fact902) (dec_true fact903) (dec_false fact904) (dec_false fact905) (dec_false fact906) (dec_false fact907) (dec_false fact908) (dec_false fact909) (dec_true fact910) (dec_false fact911) (dec_true fact912)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow759 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253137 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact913, realises759⟩
-- 10001110000101000000101: product(long-ray, non-coherent-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness761 : (TopologyByExample.TDSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(T1Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace))) := ⟨fact914, fact915, fact916, fact917, fact918, fact919, fact920, fact921, fact922, fact923, fact924, fact925, fact926, fact927, fact928, fact929, fact930, fact931, fact932, fact933, fact934, fact935, fact936⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises761 : Core.studyRow ((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)) = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  Core.mk_realises 5253233 (dec_true fact914) (dec_false fact915) (dec_false fact916) (dec_false fact917) (dec_true fact918) (dec_true fact919) (dec_true fact920) (dec_false fact921) (dec_false fact922) (dec_false fact923) (dec_false fact924) (dec_true fact925) (dec_false fact926) (dec_true fact927) (dec_false fact928) (dec_false fact929) (dec_false fact930) (dec_false fact931) (dec_false fact932) (dec_false fact933) (dec_true fact934) (dec_false fact935) (dec_true fact936)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow761 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5253233 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) × (TopologyByExample.NonCoherentAlexandrovSpace)), inferInstance, fact937, realises761⟩
-- 00001000000101010000101: closed-extension(sum(long-ray, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness827 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact938, fact940, fact941, fact942, fact943, fact944, fact945, fact946, fact947, fact948, fact949, fact950, fact951, fact952, fact953, fact954, fact955, fact956, fact957, fact958, fact959, fact960, fact961⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises827 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  Core.mk_realises 5285904 (dec_false fact938) (dec_false fact940) (dec_false fact941) (dec_false fact942) (dec_true fact943) (dec_false fact944) (dec_false fact945) (dec_false fact946) (dec_false fact947) (dec_false fact948) (dec_false fact949) (dec_true fact950) (dec_false fact951) (dec_true fact952) (dec_false fact953) (dec_true fact954) (dec_false fact955) (dec_false fact956) (dec_false fact957) (dec_false fact958) (dec_true fact959) (dec_false fact960) (dec_true fact961)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow827 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285904 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact962, realises827⟩
-- 10001000000101010000101: closed-extension(sum(long-ray, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness828 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ)))) := ⟨fact963, fact964, fact965, fact966, fact967, fact968, fact969, fact970, fact971, fact972, fact973, fact974, fact975, fact976, fact977, fact978, fact979, fact980, fact981, fact982, fact983, fact984, fact985⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises828 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  Core.mk_realises 5285905 (dec_true fact963) (dec_false fact964) (dec_false fact965) (dec_false fact966) (dec_true fact967) (dec_false fact968) (dec_false fact969) (dec_false fact970) (dec_false fact971) (dec_false fact972) (dec_false fact973) (dec_true fact974) (dec_false fact975) (dec_true fact976) (dec_false fact977) (dec_true fact978) (dec_false fact979) (dec_false fact980) (dec_false fact981) (dec_false fact982) (dec_true fact983) (dec_false fact984) (dec_true fact985)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow828 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5285905 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LongRay) ⊕ (CofiniteTopology ℕ))), inferInstance, fact986, realises828⟩
-- 00001110000101010000101: sum(long-ray, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness829 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(SecondCountableTopology ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact987, fact988, fact989, fact990, fact991, fact992, fact993, fact994, fact995, fact996, fact997, fact998, fact999, fact1000, fact1001, fact1002, fact1003, fact1004, fact1005, fact1006, fact1007, fact1008, fact1009⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises829 : Core.studyRow ((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  Core.mk_realises 5286000 (dec_false fact987) (dec_false fact988) (dec_false fact989) (dec_false fact990) (dec_true fact991) (dec_true fact992) (dec_true fact993) (dec_false fact994) (dec_false fact995) (dec_false fact996) (dec_false fact997) (dec_true fact998) (dec_false fact999) (dec_true fact1000) (dec_false fact1001) (dec_true fact1002) (dec_false fact1003) (dec_false fact1004) (dec_false fact1005) (dec_false fact1006) (dec_true fact1007) (dec_false fact1008) (dec_true fact1009)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow829 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286000 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LongRay) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1010, realises829⟩
-- 10001110000101010000101: closed-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness830 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LongRay))) := ⟨fact1011, fact1012, fact1013, fact1014, fact1015, fact1016, fact1017, fact1018, fact1019, fact1020, fact1021, fact1022, fact1023, fact1024, fact1025, fact1026, fact1027, fact1028, fact1029, fact1030, fact1031, fact1032, fact1033⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises830 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LongRay)) = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  Core.mk_realises 5286001 (dec_true fact1011) (dec_false fact1012) (dec_false fact1013) (dec_false fact1014) (dec_true fact1015) (dec_true fact1016) (dec_true fact1017) (dec_false fact1018) (dec_false fact1019) (dec_false fact1020) (dec_false fact1021) (dec_true fact1022) (dec_false fact1023) (dec_true fact1024) (dec_false fact1025) (dec_true fact1026) (dec_false fact1027) (dec_false fact1028) (dec_false fact1029) (dec_false fact1030) (dec_true fact1031) (dec_false fact1032) (dec_true fact1033)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow830 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286001 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LongRay)), inferInstance, fact1034, realises830⟩
-- 11111110000101010000101: long-ray
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness831 : (TopologyByExample.TDSpace TopologyByExample.LongRay) ∧ (T1Space TopologyByExample.LongRay) ∧ (TopologyByExample.KCSpace TopologyByExample.LongRay) ∧ (T2Space TopologyByExample.LongRay) ∧ (TopologyByExample.DSpace TopologyByExample.LongRay) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.LongRay) ∧ (TopologyByExample.SoberSpace TopologyByExample.LongRay) ∧ (¬(AlexandrovDiscrete TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.ScottTopologySpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.BSpace TopologyByExample.LongRay)) ∧ (¬(TopologyByExample.CSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.LongRay) ∧ (¬(CompactSpace TopologyByExample.LongRay)) ∧ (LocallyCompactSpace TopologyByExample.LongRay) ∧ (¬(PrespectralSpace TopologyByExample.LongRay)) ∧ (TopologyByExample.CoherentSpace TopologyByExample.LongRay) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.LongRay)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.LongRay)) ∧ (¬(Finite TopologyByExample.LongRay)) ∧ (¬(Countable TopologyByExample.LongRay)) ∧ (FirstCountableTopology TopologyByExample.LongRay) ∧ (¬(SecondCountableTopology TopologyByExample.LongRay)) ∧ (BaireSpace TopologyByExample.LongRay) := ⟨Shared03.fact369, Shared03.fact352, Shared03.fact357, Shared03.fact351, Shared03.fact378, Shared03.fact386, Shared03.fact384, Shared03.fact356, Shared03.fact382, Shared03.fact363, Shared03.fact370, Shared03.fact374, Shared03.fact372, Shared03.fact373, Shared03.fact362, Shared03.fact371, Shared03.fact381, Shared03.fact361, Shared03.fact379, Shared03.fact377, Shared03.fact380, Shared03.fact383, Shared03.fact368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises831 : Core.studyRow (TopologyByExample.LongRay) = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  Core.mk_realises 5286015 (dec_true Shared03.fact369) (dec_true Shared03.fact352) (dec_true Shared03.fact357) (dec_true Shared03.fact351) (dec_true Shared03.fact378) (dec_true Shared03.fact386) (dec_true Shared03.fact384) (dec_false Shared03.fact356) (dec_false Shared03.fact382) (dec_false Shared03.fact363) (dec_false Shared03.fact370) (dec_true Shared03.fact374) (dec_false Shared03.fact372) (dec_true Shared03.fact373) (dec_false Shared03.fact362) (dec_true Shared03.fact371) (dec_false Shared03.fact381) (dec_false Shared03.fact361) (dec_false Shared03.fact379) (dec_false Shared03.fact377) (dec_true Shared03.fact380) (dec_false Shared03.fact383) (dec_true Shared03.fact368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow831 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5286015 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LongRay), inferInstance, Shared03.fact385, realises831⟩
-- 10001110000111010000101: open-extension(long-ray)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness842 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (¬(Countable (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) ∧ (¬(SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.LongRay)))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.LongRay))) := ⟨fact1035, fact1036, fact1037, fact1038, fact1039, fact1040, fact1041, fact1042, fact1043, fact1044, fact1045, fact1046, fact1047, fact1048, fact1049, fact1050, fact1051, fact1052, fact1053, fact1054, fact1055, fact1056, fact1057⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises842 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.LongRay)) = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  Core.mk_realises 5290097 (dec_true fact1035) (dec_false fact1036) (dec_false fact1037) (dec_false fact1038) (dec_true fact1039) (dec_true fact1040) (dec_true fact1041) (dec_false fact1042) (dec_false fact1043) (dec_false fact1044) (dec_false fact1045) (dec_true fact1046) (dec_true fact1047) (dec_true fact1048) (dec_false fact1049) (dec_true fact1050) (dec_false fact1051) (dec_false fact1052) (dec_false fact1053) (dec_false fact1054) (dec_true fact1055) (dec_false fact1056) (dec_true fact1057)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow842 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (5290097 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.LongRay)), inferInstance, fact1058, realises842⟩
-- 10000000000000000000111: sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness889 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1059, fact1060, fact1061, fact1062, fact1063, fact1064, fact1065, fact1066, fact1067, fact1068, fact1069, fact1070, fact1071, fact1072, fact1073, fact1074, fact1075, fact1076, fact1077, fact1078, fact1079, fact1080, fact1081⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises889 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  Core.mk_realises 7340033 (dec_true fact1059) (dec_false fact1060) (dec_false fact1061) (dec_false fact1062) (dec_false fact1063) (dec_false fact1064) (dec_false fact1065) (dec_false fact1066) (dec_false fact1067) (dec_false fact1068) (dec_false fact1069) (dec_false fact1070) (dec_false fact1071) (dec_false fact1072) (dec_false fact1073) (dec_false fact1074) (dec_false fact1075) (dec_false fact1076) (dec_false fact1077) (dec_false fact1078) (dec_true fact1079) (dec_true fact1080) (dec_true fact1081)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow889 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340033 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1082, realises889⟩
-- 00001110000000000000111: sum(k-topology, product(telophase, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness892 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) := ⟨fact1083, fact1084, fact1085, fact1086, fact1087, fact1088, fact1089, fact1090, fact1091, fact1092, fact1093, fact1094, fact1095, fact1096, fact1097, fact1098, fact1099, fact1100, fact1101, fact1102, fact1103, fact1104, fact1105⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises892 : Core.studyRow ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  Core.mk_realises 7340144 (dec_false fact1083) (dec_false fact1084) (dec_false fact1085) (dec_false fact1086) (dec_true fact1087) (dec_true fact1088) (dec_true fact1089) (dec_false fact1090) (dec_false fact1091) (dec_false fact1092) (dec_false fact1093) (dec_false fact1094) (dec_false fact1095) (dec_false fact1096) (dec_false fact1097) (dec_false fact1098) (dec_false fact1099) (dec_false fact1100) (dec_false fact1101) (dec_false fact1102) (dec_true fact1103) (dec_true fact1104) (dec_true fact1105)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow892 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7340144 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))), inferInstance, fact1106, realises892⟩
-- 10000000000010000000111: open-extension(sum(k-topology, product(nat-two-tops-alexandrov, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness897 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1107, fact1111, fact1112, fact1113, fact1114, fact1115, fact1116, fact1117, fact1118, fact1119, fact1120, fact1121, fact1122, fact1123, fact1124, fact1125, fact1126, fact1127, fact1128, fact1129, fact1130, fact1131, fact1132⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises897 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  Core.mk_realises 7344129 (dec_true fact1107) (dec_false fact1111) (dec_false fact1112) (dec_false fact1113) (dec_false fact1114) (dec_false fact1115) (dec_false fact1116) (dec_false fact1117) (dec_false fact1118) (dec_false fact1119) (dec_false fact1120) (dec_false fact1121) (dec_true fact1122) (dec_false fact1123) (dec_false fact1124) (dec_false fact1125) (dec_false fact1126) (dec_false fact1127) (dec_false fact1128) (dec_false fact1129) (dec_true fact1130) (dec_true fact1131) (dec_true fact1132)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow897 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344129 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.NatTwoTopsAlexSpace) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1133, realises897⟩
-- 00001110000010000000111: open-extension(sum(k-topology, product(telophase, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness900 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1134, fact1138, fact1139, fact1140, fact1141, fact1142, fact1143, fact1144, fact1145, fact1146, fact1147, fact1148, fact1149, fact1150, fact1151, fact1152, fact1153, fact1154, fact1155, fact1156, fact1157, fact1158, fact1159⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises900 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  Core.mk_realises 7344240 (dec_false fact1134) (dec_false fact1138) (dec_false fact1139) (dec_false fact1140) (dec_true fact1141) (dec_true fact1142) (dec_true fact1143) (dec_false fact1144) (dec_false fact1145) (dec_false fact1146) (dec_false fact1147) (dec_false fact1148) (dec_true fact1149) (dec_false fact1150) (dec_false fact1151) (dec_false fact1152) (dec_false fact1153) (dec_false fact1154) (dec_false fact1155) (dec_false fact1156) (dec_true fact1157) (dec_true fact1158) (dec_true fact1159)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow900 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7344240 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((TopologyByExample.Telophase) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1160, realises900⟩
-- 10000000000101000000111: closed-extension(product(line-two-origins, nat-upper-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness904 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) := ⟨fact1161, fact1163, fact1164, fact1165, fact1166, fact1167, fact1168, fact1169, fact1170, fact1171, fact1172, fact1173, fact1174, fact1175, fact1176, fact1177, fact1178, fact1179, fact1180, fact1181, fact1182, fact1183, fact1184⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises904 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))) = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  Core.mk_realises 7350273 (dec_true fact1161) (dec_false fact1163) (dec_false fact1164) (dec_false fact1165) (dec_false fact1166) (dec_false fact1167) (dec_false fact1168) (dec_false fact1169) (dec_false fact1170) (dec_false fact1171) (dec_false fact1172) (dec_true fact1173) (dec_false fact1174) (dec_true fact1175) (dec_false fact1176) (dec_false fact1177) (dec_false fact1178) (dec_false fact1179) (dec_false fact1180) (dec_false fact1181) (dec_true fact1182) (dec_true fact1183) (dec_true fact1184)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow904 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350273 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace))), inferInstance, fact1185, realises904⟩
-- 00001000000101000000111: closed-extension(sum(line-two-origins, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness905 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1186, fact1188, fact1189, fact1190, fact1191, fact1192, fact1193, fact1194, fact1195, fact1196, fact1197, fact1198, fact1199, fact1200, fact1201, fact1202, fact1203, fact1204, fact1205, fact1206, fact1207, fact1208, fact1209⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises905 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  Core.mk_realises 7350288 (dec_false fact1186) (dec_false fact1188) (dec_false fact1189) (dec_false fact1190) (dec_true fact1191) (dec_false fact1192) (dec_false fact1193) (dec_false fact1194) (dec_false fact1195) (dec_false fact1196) (dec_false fact1197) (dec_true fact1198) (dec_false fact1199) (dec_true fact1200) (dec_false fact1201) (dec_false fact1202) (dec_false fact1203) (dec_false fact1204) (dec_false fact1205) (dec_false fact1206) (dec_true fact1207) (dec_true fact1208) (dec_true fact1209)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow905 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350288 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.LineWithOrigins Bool) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1210, realises905⟩
-- 00001110000101000000111: product(line-two-origins, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness907 : (¬(TopologyByExample.TDSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(CompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (¬(PrespectralSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace))) := ⟨fact1211, fact1212, fact1213, fact1214, fact1215, fact1216, fact1217, fact1218, fact1219, fact1220, fact1221, fact1222, fact1223, fact1224, fact1225, fact1226, fact1227, fact1228, fact1229, fact1230, fact1231, fact1232, fact1233⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises907 : Core.studyRow ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  Core.mk_realises 7350384 (dec_false fact1211) (dec_false fact1212) (dec_false fact1213) (dec_false fact1214) (dec_true fact1215) (dec_true fact1216) (dec_true fact1217) (dec_false fact1218) (dec_false fact1219) (dec_false fact1220) (dec_false fact1221) (dec_true fact1222) (dec_false fact1223) (dec_true fact1224) (dec_false fact1225) (dec_false fact1226) (dec_false fact1227) (dec_false fact1228) (dec_false fact1229) (dec_false fact1230) (dec_true fact1231) (dec_true fact1232) (dec_true fact1233)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow907 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350384 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatTopScottSpace)), inferInstance, fact1234, realises907⟩
-- 10001110000101000000111: closed-extension(line-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness908 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool))) := ⟨fact1235, fact1236, fact1237, fact1238, fact1239, fact1240, fact1241, fact1242, fact1243, fact1244, fact1245, fact1246, fact1247, fact1248, fact1249, fact1250, fact1251, fact1252, fact1253, fact1254, fact1255, fact1256, fact1257⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises908 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)) = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  Core.mk_realises 7350385 (dec_true fact1235) (dec_false fact1236) (dec_false fact1237) (dec_false fact1238) (dec_true fact1239) (dec_true fact1240) (dec_true fact1241) (dec_false fact1242) (dec_false fact1243) (dec_false fact1244) (dec_false fact1245) (dec_true fact1246) (dec_false fact1247) (dec_true fact1248) (dec_false fact1249) (dec_false fact1250) (dec_false fact1251) (dec_false fact1252) (dec_false fact1253) (dec_false fact1254) (dec_true fact1255) (dec_true fact1256) (dec_true fact1257)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow908 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350385 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.LineWithOrigins Bool)), inferInstance, fact1258, realises908⟩
-- 11001110000101000000111: line-two-origins
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness909 : (TopologyByExample.TDSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (T1Space (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(T2Space (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.DSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (TopologyByExample.SoberSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(AlexandrovDiscrete (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(CompactSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (LocallyCompactSpace (TopologyByExample.LineWithOrigins Bool)) ∧ (¬(PrespectralSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Finite (TopologyByExample.LineWithOrigins Bool))) ∧ (¬(Countable (TopologyByExample.LineWithOrigins Bool))) ∧ (FirstCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (SecondCountableTopology (TopologyByExample.LineWithOrigins Bool)) ∧ (BaireSpace (TopologyByExample.LineWithOrigins Bool)) := ⟨Shared01.fact1309, Shared02.fact1407, Shared00.fact351, Shared00.fact355, Shared02.fact1408, Shared00.fact356, Shared00.fact353, Shared00.fact332, Shared00.fact352, Shared00.fact331, Shared00.fact337, Shared02.fact1398, Shared02.fact1391, Shared02.fact1397, Shared02.fact1394, Shared02.fact1386, Shared02.fact1415, Shared00.fact357, Shared00.fact350, Shared02.fact1404, fact271, fact273, Shared00.fact334⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises909 : Core.studyRow (TopologyByExample.LineWithOrigins Bool) = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  Core.mk_realises 7350387 (dec_true Shared01.fact1309) (dec_true Shared02.fact1407) (dec_false Shared00.fact351) (dec_false Shared00.fact355) (dec_true Shared02.fact1408) (dec_true Shared00.fact356) (dec_true Shared00.fact353) (dec_false Shared00.fact332) (dec_false Shared00.fact352) (dec_false Shared00.fact331) (dec_false Shared00.fact337) (dec_true Shared02.fact1398) (dec_false Shared02.fact1391) (dec_true Shared02.fact1397) (dec_false Shared02.fact1394) (dec_false Shared02.fact1386) (dec_false Shared02.fact1415) (dec_false Shared00.fact357) (dec_false Shared00.fact350) (dec_false Shared02.fact1404) (dec_true fact271) (dec_true fact273) (dec_true Shared00.fact334)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow909 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7350387 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.LineWithOrigins Bool), inferInstance, Shared02.fact1425, realises909⟩
-- 00001000000101100000111: closed-extension(sum(product(cofinite-naturals, nat-top-scott), product(khalimsky-line, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness929 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1259, fact1261, fact1262, fact1263, fact1264, fact1265, fact1266, fact1267, fact1268, fact1269, fact1270, fact1271, fact1272, fact1273, fact1274, fact1275, fact1276, fact1277, fact1278, fact1279, fact1280, fact1281, fact1282⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises929 : Core.studyRow (TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  Core.mk_realises 7366672 (dec_false fact1259) (dec_false fact1261) (dec_false fact1262) (dec_false fact1263) (dec_true fact1264) (dec_false fact1265) (dec_false fact1266) (dec_false fact1267) (dec_false fact1268) (dec_false fact1269) (dec_false fact1270) (dec_true fact1271) (dec_false fact1272) (dec_true fact1273) (dec_true fact1274) (dec_false fact1275) (dec_false fact1276) (dec_false fact1277) (dec_false fact1278) (dec_false fact1279) (dec_true fact1280) (dec_true fact1281) (dec_true fact1282)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow929 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366672 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1283, realises929⟩
-- 10001000000101100000111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, cantor-two-origins)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness930 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace))))) := ⟨fact1284, fact1286, fact1287, fact1288, fact1289, fact1290, fact1291, fact1292, fact1293, fact1294, fact1295, fact1296, fact1297, fact1298, fact1299, fact1300, fact1301, fact1302, fact1303, fact1304, fact1305, fact1306, fact1307⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises930 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))) = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  Core.mk_realises 7366673 (dec_true fact1284) (dec_false fact1286) (dec_false fact1287) (dec_false fact1288) (dec_true fact1289) (dec_false fact1290) (dec_false fact1291) (dec_false fact1292) (dec_false fact1293) (dec_false fact1294) (dec_false fact1295) (dec_true fact1296) (dec_false fact1297) (dec_true fact1298) (dec_true fact1299) (dec_false fact1300) (dec_false fact1301) (dec_false fact1302) (dec_false fact1303) (dec_false fact1304) (dec_true fact1305) (dec_true fact1306) (dec_true fact1307)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow930 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366673 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.CantorTwoOriginsSpace)))), inferInstance, fact1308, realises930⟩
-- 00001110000101100000111: sum(nat-top-scott, product(khalimsky-line, cantor-two-origins))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness931 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (¬(Countable ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) := ⟨fact1309, fact1310, fact1311, fact1312, fact1313, fact1315, fact1317, fact1318, fact1320, fact1322, fact1324, fact1325, fact1326, fact1327, fact1328, fact1329, fact1330, fact1331, fact1332, fact1333, fact1334, fact1335, fact1337⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises931 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  Core.mk_realises 7366768 (dec_false fact1309) (dec_false fact1310) (dec_false fact1311) (dec_false fact1312) (dec_true fact1313) (dec_true fact1315) (dec_true fact1317) (dec_false fact1318) (dec_false fact1320) (dec_false fact1322) (dec_false fact1324) (dec_true fact1325) (dec_false fact1326) (dec_true fact1327) (dec_true fact1328) (dec_false fact1329) (dec_false fact1330) (dec_false fact1331) (dec_false fact1332) (dec_false fact1333) (dec_true fact1334) (dec_true fact1335) (dec_true fact1337)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow931 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366768 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))), inferInstance, fact1338, realises931⟩
-- 10001110000101100000111: product(khalimsky-line, cantor-two-origins)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness932 : (TopologyByExample.TDSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(T1Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(T2Space ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(CompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (LocallyCompactSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (PrespectralSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Finite ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (¬(Countable ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) ∧ (BaireSpace ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace))) := ⟨fact1339, fact1340, fact1341, fact1342, fact351, fact1314, fact1316, fact1343, fact1319, fact1321, fact1323, fact359, fact363, fact365, fact367, fact369, fact371, fact1344, fact1345, fact375, fact377, fact379, fact1336⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises932 : Core.studyRow ((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)) = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  Core.mk_realises 7366769 (dec_true fact1339) (dec_false fact1340) (dec_false fact1341) (dec_false fact1342) (dec_true fact351) (dec_true fact1314) (dec_true fact1316) (dec_false fact1343) (dec_false fact1319) (dec_false fact1321) (dec_false fact1323) (dec_true fact359) (dec_false fact363) (dec_true fact365) (dec_true fact367) (dec_false fact369) (dec_false fact371) (dec_false fact1344) (dec_false fact1345) (dec_false fact375) (dec_true fact377) (dec_true fact379) (dec_true fact1336)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow932 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7366769 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KhalimskyLine) × (TopologyByExample.CantorTwoOriginsSpace)), inferInstance, fact382, realises932⟩
-- 10000000000000010000111: sum(k-topology, nat-two-tops-alexandrov)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness952 : (TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) := ⟨fact1346, fact1347, fact1348, fact1349, fact1350, fact1351, fact1352, fact1353, fact1354, fact1355, fact1356, fact1357, fact1358, fact1359, fact1360, fact1361, fact1362, fact1363, fact1364, fact1365, fact1366, fact1367, fact1368⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises952 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)) = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  Core.mk_realises 7372801 (dec_true fact1346) (dec_false fact1347) (dec_false fact1348) (dec_false fact1349) (dec_false fact1350) (dec_false fact1351) (dec_false fact1352) (dec_false fact1353) (dec_false fact1354) (dec_false fact1355) (dec_false fact1356) (dec_false fact1357) (dec_false fact1358) (dec_false fact1359) (dec_false fact1360) (dec_true fact1361) (dec_false fact1362) (dec_false fact1363) (dec_false fact1364) (dec_false fact1365) (dec_true fact1366) (dec_true fact1367) (dec_true fact1368)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow952 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372801 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)), inferInstance, fact1369, realises952⟩
-- 00001000000000010000111: closed-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness953 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1370, fact1371, fact1372, fact1373, fact1374, fact1375, fact1376, fact1377, fact1378, fact1379, fact1380, fact1381, fact1382, fact1383, fact1384, fact1385, fact1386, fact1387, fact1388, fact1389, fact1390, fact1391, fact1392⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises953 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  Core.mk_realises 7372816 (dec_false fact1370) (dec_false fact1371) (dec_false fact1372) (dec_false fact1373) (dec_true fact1374) (dec_false fact1375) (dec_false fact1376) (dec_false fact1377) (dec_false fact1378) (dec_false fact1379) (dec_false fact1380) (dec_false fact1381) (dec_false fact1382) (dec_false fact1383) (dec_false fact1384) (dec_true fact1385) (dec_false fact1386) (dec_false fact1387) (dec_false fact1388) (dec_false fact1389) (dec_true fact1390) (dec_true fact1391) (dec_true fact1392)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow953 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372816 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1393, realises953⟩
-- 00001110000000010000111: sum(k-topology, nat-top-scott)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness955 : (¬(TopologyByExample.TDSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T1Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(T2Space ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologyByExample.CoreCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(CompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(PrespectralSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Finite ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(Countable ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (FirstCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (SecondCountableTopology ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) ∧ (BaireSpace ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) := ⟨fact1394, fact1395, fact1396, fact1397, fact1398, fact1399, fact1400, fact1401, fact1402, fact1403, fact1404, fact1405, fact1406, fact1407, fact1408, fact1409, fact1410, fact1411, fact1412, fact1413, fact1414, fact1415, fact1416⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises955 : Core.studyRow ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)) = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  Core.mk_realises 7372912 (dec_false fact1394) (dec_false fact1395) (dec_false fact1396) (dec_false fact1397) (dec_true fact1398) (dec_true fact1399) (dec_true fact1400) (dec_false fact1401) (dec_false fact1402) (dec_false fact1403) (dec_false fact1404) (dec_false fact1405) (dec_false fact1406) (dec_false fact1407) (dec_false fact1408) (dec_true fact1409) (dec_false fact1410) (dec_false fact1411) (dec_false fact1412) (dec_false fact1413) (dec_true fact1414) (dec_true fact1415) (dec_true fact1416)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow955 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7372912 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)), inferInstance, fact1417, realises955⟩
-- 10000000000010010000111: open-extension(sum(k-topology, nat-two-tops-alexandrov))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness960 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace)))) := ⟨fact1418, fact1420, fact1421, fact1422, fact1423, fact1424, fact1425, fact1426, fact1427, fact1428, fact1429, fact1430, fact1431, fact1432, fact1433, fact1434, fact1435, fact1436, fact1437, fact1438, fact1439, fact1440, fact1441⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises960 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))) = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  Core.mk_realises 7376897 (dec_true fact1418) (dec_false fact1420) (dec_false fact1421) (dec_false fact1422) (dec_false fact1423) (dec_false fact1424) (dec_false fact1425) (dec_false fact1426) (dec_false fact1427) (dec_false fact1428) (dec_false fact1429) (dec_false fact1430) (dec_true fact1431) (dec_false fact1432) (dec_false fact1433) (dec_true fact1434) (dec_false fact1435) (dec_false fact1436) (dec_false fact1437) (dec_false fact1438) (dec_true fact1439) (dec_true fact1440) (dec_true fact1441)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow960 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376897 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTwoTopsAlexSpace))), inferInstance, fact1442, realises960⟩
-- 00001000000010010000111: closed-extension(open-extension(sum(k-topology, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness961 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1443, fact1444, fact1446, fact1450, fact1451, fact1445, fact1452, fact1453, fact1454, fact1455, fact1456, fact1457, fact1458, fact1459, fact1460, fact1461, fact1462, fact1465, fact1466, fact1467, fact1468, fact1469, fact1470⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises961 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  Core.mk_realises 7376912 (dec_false fact1443) (dec_false fact1444) (dec_false fact1446) (dec_false fact1450) (dec_true fact1451) (dec_false fact1445) (dec_false fact1452) (dec_false fact1453) (dec_false fact1454) (dec_false fact1455) (dec_false fact1456) (dec_false fact1457) (dec_true fact1458) (dec_false fact1459) (dec_false fact1460) (dec_true fact1461) (dec_false fact1462) (dec_false fact1465) (dec_false fact1466) (dec_false fact1467) (dec_true fact1468) (dec_true fact1469) (dec_true fact1470)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow961 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7376912 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1471, realises961⟩
-- 00001110000010010000111: open-extension(sum(k-topology, nat-top-scott))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness963 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (¬(Countable (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace)))) := ⟨fact1472, fact1474, fact1475, fact1476, fact1477, fact1478, fact1479, fact1480, fact1481, fact1482, fact1483, fact1484, fact1485, fact1486, fact1487, fact1488, fact1489, fact1490, fact1491, fact1492, fact1493, fact1494, fact1495⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises963 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))) = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  Core.mk_realises 7377008 (dec_false fact1472) (dec_false fact1474) (dec_false fact1475) (dec_false fact1476) (dec_true fact1477) (dec_true fact1478) (dec_true fact1479) (dec_false fact1480) (dec_false fact1481) (dec_false fact1482) (dec_false fact1483) (dec_false fact1484) (dec_true fact1485) (dec_false fact1486) (dec_false fact1487) (dec_true fact1488) (dec_false fact1489) (dec_false fact1490) (dec_false fact1491) (dec_false fact1492) (dec_true fact1493) (dec_true fact1494) (dec_true fact1495)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow963 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7377008 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.KTopology) ⊕ (TopologyByExample.NatTopScottSpace))), inferInstance, fact1496, realises963⟩
-- 00000000000101110001111: closed-extension(sum(nat-top-scott, sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1071 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) := ⟨fact1497, fact1499, fact1500, fact1501, fact1502, fact1503, fact1504, fact1505, fact1506, fact1507, fact1508, fact1509, fact1510, fact1511, fact1512, fact1513, fact1514, fact1515, fact1516, fact1517, fact1518, fact1519, fact1520⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1071 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  Core.mk_realises 7923712 (dec_false fact1497) (dec_false fact1499) (dec_false fact1500) (dec_false fact1501) (dec_false fact1502) (dec_false fact1503) (dec_false fact1504) (dec_false fact1505) (dec_false fact1506) (dec_false fact1507) (dec_false fact1508) (dec_true fact1509) (dec_false fact1510) (dec_true fact1511) (dec_true fact1512) (dec_true fact1513) (dec_false fact1514) (dec_false fact1515) (dec_false fact1516) (dec_true fact1517) (dec_true fact1518) (dec_true fact1519) (dec_true fact1520)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1071 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.NatTopScottSpace) ⊕ ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))), inferInstance, fact1521, realises1071⟩
-- 10000000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-upper-alexandrov)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1072 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace))))) := ⟨fact1522, fact1524, fact1525, fact1526, fact1527, fact1528, fact1529, fact1530, fact1531, fact1532, fact1533, fact1534, fact1535, fact1536, fact1537, fact1538, fact1539, fact1540, fact1541, fact1542, fact1543, fact1544, fact1545⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1072 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))) = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  Core.mk_realises 7923713 (dec_true fact1522) (dec_false fact1524) (dec_false fact1525) (dec_false fact1526) (dec_false fact1527) (dec_false fact1528) (dec_false fact1529) (dec_false fact1530) (dec_false fact1531) (dec_false fact1532) (dec_false fact1533) (dec_true fact1534) (dec_false fact1535) (dec_true fact1536) (dec_true fact1537) (dec_true fact1538) (dec_false fact1539) (dec_false fact1540) (dec_false fact1541) (dec_true fact1542) (dec_true fact1543) (dec_true fact1544) (dec_true fact1545)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1072 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923713 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatUpperSpace)))), inferInstance, fact1546, realises1072⟩
-- 00001000000101110001111: closed-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1073 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) := ⟨fact1547, fact1548, fact1549, fact1550, fact1551, fact1552, fact1553, fact1554, fact1555, fact1556, fact1557, fact1558, fact1559, fact1560, fact1561, fact1562, fact1563, fact1564, fact1565, fact1566, fact1567, fact1568, fact1569⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1073 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))) = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  Core.mk_realises 7923728 (dec_false fact1547) (dec_false fact1548) (dec_false fact1549) (dec_false fact1550) (dec_true fact1551) (dec_false fact1552) (dec_false fact1553) (dec_false fact1554) (dec_false fact1555) (dec_false fact1556) (dec_false fact1557) (dec_true fact1558) (dec_false fact1559) (dec_true fact1560) (dec_true fact1561) (dec_true fact1562) (dec_false fact1563) (dec_false fact1564) (dec_false fact1565) (dec_true fact1566) (dec_true fact1567) (dec_true fact1568) (dec_true fact1569)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1073 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923728 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))), inferInstance, fact1570, realises1073⟩
-- 10001000000101110001111: closed-extension(sum(khalimsky-line, cofinite-naturals))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1074 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(CompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (Countable (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) ∧ (BaireSpace (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) := ⟨fact1571, fact1572, fact1573, fact1574, fact1575, fact1576, fact1577, fact1578, fact1579, fact1580, fact1581, fact1582, fact1583, fact1584, fact1585, fact1586, fact1587, fact1588, fact1589, fact1590, fact1591, fact1592, fact1593⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1074 : Core.studyRow (TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))) = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  Core.mk_realises 7923729 (dec_true fact1571) (dec_false fact1572) (dec_false fact1573) (dec_false fact1574) (dec_true fact1575) (dec_false fact1576) (dec_false fact1577) (dec_false fact1578) (dec_false fact1579) (dec_false fact1580) (dec_false fact1581) (dec_true fact1582) (dec_false fact1583) (dec_true fact1584) (dec_true fact1585) (dec_true fact1586) (dec_false fact1587) (dec_false fact1588) (dec_false fact1589) (dec_true fact1590) (dec_true fact1591) (dec_true fact1592) (dec_true fact1593)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1074 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7923729 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))), inferInstance, fact1594, realises1074⟩
-- 00001110111101110001111: sum(nat-top-scott, khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1082 : (¬(TopologyByExample.TDSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T1Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.ScottTopologySpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(CompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (Countable ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) := ⟨Shared00.fact1255, Shared00.fact1257, Shared00.fact1251, Shared00.fact1258, fact1595, fact1596, fact1597, Shared00.fact1240, fact1598, Shared00.fact1241, Shared00.fact1242, Shared00.fact1247, Shared00.fact1245, Shared00.fact1252, Shared00.fact1246, Shared00.fact1244, Shared00.fact1253, Shared00.fact1259, Shared00.fact1249, Shared00.fact1248, Shared00.fact1250, Shared00.fact1254, fact1599⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1082 : Core.studyRow ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  Core.mk_realises 7925616 (dec_false Shared00.fact1255) (dec_false Shared00.fact1257) (dec_false Shared00.fact1251) (dec_false Shared00.fact1258) (dec_true fact1595) (dec_true fact1596) (dec_true fact1597) (dec_false Shared00.fact1240) (dec_true fact1598) (dec_true Shared00.fact1241) (dec_true Shared00.fact1242) (dec_true Shared00.fact1247) (dec_false Shared00.fact1245) (dec_true Shared00.fact1252) (dec_true Shared00.fact1246) (dec_true Shared00.fact1244) (dec_false Shared00.fact1253) (dec_false Shared00.fact1259) (dec_false Shared00.fact1249) (dec_true Shared00.fact1248) (dec_true Shared00.fact1250) (dec_true Shared00.fact1254) (dec_true fact1599)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1082 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925616 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)), inferInstance, Shared00.fact1256, realises1082⟩
-- 10001111111101110001111: khalimsky-line
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1084 : (TopologyByExample.TDSpace TopologyByExample.KhalimskyLine) ∧ (¬(T1Space TopologyByExample.KhalimskyLine)) ∧ (¬(TopologyByExample.KCSpace TopologyByExample.KhalimskyLine)) ∧ (¬(T2Space TopologyByExample.KhalimskyLine)) ∧ (TopologyByExample.DSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.WellFilteredSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.SoberSpace TopologyByExample.KhalimskyLine) ∧ (AlexandrovDiscrete TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.ScottTopologySpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.BSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoreCompactSpace TopologyByExample.KhalimskyLine) ∧ (¬(CompactSpace TopologyByExample.KhalimskyLine)) ∧ (LocallyCompactSpace TopologyByExample.KhalimskyLine) ∧ (PrespectralSpace TopologyByExample.KhalimskyLine) ∧ (TopologyByExample.CoherentSpace TopologyByExample.KhalimskyLine) ∧ (¬(TopologicalSpace.NoetherianSpace TopologyByExample.KhalimskyLine)) ∧ (¬(ZeroDimensionalSpace TopologyByExample.KhalimskyLine)) ∧ (¬(Finite TopologyByExample.KhalimskyLine)) ∧ (Countable TopologyByExample.KhalimskyLine) ∧ (FirstCountableTopology TopologyByExample.KhalimskyLine) ∧ (SecondCountableTopology TopologyByExample.KhalimskyLine) ∧ (BaireSpace TopologyByExample.KhalimskyLine) := ⟨Shared03.fact345, Shared03.fact347, Shared03.fact335, Shared03.fact348, Shared03.fact329, Shared03.fact349, Shared03.fact343, Shared03.fact314, Shared03.fact340, Shared03.fact315, Shared03.fact319, Shared03.fact327, Shared03.fact323, Shared03.fact326, Shared03.fact324, Shared03.fact320, Shared03.fact336, Shared03.fact334, Shared03.fact330, Shared03.fact328, Shared03.fact331, Shared03.fact341, Shared03.fact317⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1084 : Core.studyRow (TopologyByExample.KhalimskyLine) = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  Core.mk_realises 7925745 (dec_true Shared03.fact345) (dec_false Shared03.fact347) (dec_false Shared03.fact335) (dec_false Shared03.fact348) (dec_true Shared03.fact329) (dec_true Shared03.fact349) (dec_true Shared03.fact343) (dec_true Shared03.fact314) (dec_true Shared03.fact340) (dec_true Shared03.fact315) (dec_true Shared03.fact319) (dec_true Shared03.fact327) (dec_false Shared03.fact323) (dec_true Shared03.fact326) (dec_true Shared03.fact324) (dec_true Shared03.fact320) (dec_false Shared03.fact336) (dec_false Shared03.fact334) (dec_false Shared03.fact330) (dec_true Shared03.fact328) (dec_true Shared03.fact331) (dec_true Shared03.fact341) (dec_true Shared03.fact317)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1084 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7925745 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.KhalimskyLine), inferInstance, Shared03.fact342, realises1084⟩
-- 00001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, product(cofinite-naturals, nat-top-scott))))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1087 : (¬(TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace)))))) := ⟨fact1600, fact1601, fact1603, fact1607, fact1608, fact1602, fact1609, fact1610, fact1611, fact1612, fact1613, fact1614, fact1615, fact1616, fact1617, fact1618, fact1619, fact1622, fact1623, fact1624, fact1625, fact1626, fact1627⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1087 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))) = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  Core.mk_realises 7927824 (dec_false fact1600) (dec_false fact1601) (dec_false fact1603) (dec_false fact1607) (dec_true fact1608) (dec_false fact1602) (dec_false fact1609) (dec_false fact1610) (dec_false fact1611) (dec_false fact1612) (dec_false fact1613) (dec_true fact1614) (dec_true fact1615) (dec_true fact1616) (dec_true fact1617) (dec_true fact1618) (dec_false fact1619) (dec_false fact1622) (dec_false fact1623) (dec_true fact1624) (dec_true fact1625) (dec_true fact1626) (dec_true fact1627)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1087 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927824 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ ((CofiniteTopology ℕ) × (TopologyByExample.NatTopScottSpace))))), inferInstance, fact1628, realises1087⟩
-- 10001000000111110001111: closed-extension(open-extension(sum(khalimsky-line, cofinite-naturals)))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1088 : (TopologyByExample.TDSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(T1Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(T2Space (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.DSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologyByExample.WellFilteredSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.SoberSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.ScottTopologySpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.BSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(TopologyByExample.CSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (CompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (LocallyCompactSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (PrespectralSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (¬(Finite (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))))) ∧ (Countable (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (FirstCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (SecondCountableTopology (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) ∧ (BaireSpace (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ))))) := ⟨fact1629, fact1641, fact1643, fact1646, fact1647, fact1642, fact1648, fact1649, fact1650, fact1651, fact1652, fact1653, fact1654, fact1655, fact1656, fact1657, fact1658, fact1660, fact1661, fact1662, fact1663, fact1664, fact1665⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1088 : Core.studyRow (TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))) = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  Core.mk_realises 7927825 (dec_true fact1629) (dec_false fact1641) (dec_false fact1643) (dec_false fact1646) (dec_true fact1647) (dec_false fact1642) (dec_false fact1648) (dec_false fact1649) (dec_false fact1650) (dec_false fact1651) (dec_false fact1652) (dec_true fact1653) (dec_true fact1654) (dec_true fact1655) (dec_true fact1656) (dec_true fact1657) (dec_false fact1658) (dec_false fact1660) (dec_false fact1661) (dec_true fact1662) (dec_true fact1663) (dec_true fact1664) (dec_true fact1665)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1088 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7927825 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.ClosedExtension (TopologyByExample.OpenExtension ((TopologyByExample.KhalimskyLine) ⊕ (CofiniteTopology ℕ)))), inferInstance, fact1666, realises1088⟩
-- 00001110111111110001111: open-extension(sum(nat-top-scott, khalimsky-line))
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1096 : (¬(TopologyByExample.TDSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T1Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(T2Space (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(AlexandrovDiscrete (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (CompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (¬(Finite (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))))) ∧ (Countable (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) ∧ (BaireSpace (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine)))) := ⟨fact1667, fact1669, fact1670, fact1671, fact1672, fact1673, fact1674, fact1675, fact1676, fact1677, fact1678, fact1679, fact1680, fact1681, fact1682, fact1683, fact1684, fact1685, fact1686, fact1687, fact1688, fact1689, fact1690⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1096 : Core.studyRow (TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))) = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  Core.mk_realises 7929712 (dec_false fact1667) (dec_false fact1669) (dec_false fact1670) (dec_false fact1671) (dec_true fact1672) (dec_true fact1673) (dec_true fact1674) (dec_false fact1675) (dec_true fact1676) (dec_true fact1677) (dec_true fact1678) (dec_true fact1679) (dec_true fact1680) (dec_true fact1681) (dec_true fact1682) (dec_true fact1683) (dec_false fact1684) (dec_false fact1685) (dec_false fact1686) (dec_true fact1687) (dec_true fact1688) (dec_true fact1689) (dec_true fact1690)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1096 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929712 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension ((TopologyByExample.NatTopScottSpace) ⊕ (TopologyByExample.KhalimskyLine))), inferInstance, fact1691, realises1096⟩
-- 10001111111111110001111: open-extension(khalimsky-line)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1098 : (TopologyByExample.TDSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(T1Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(TopologyByExample.KCSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(T2Space (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (TopologyByExample.DSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.WellFilteredSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.SoberSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (AlexandrovDiscrete (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.ScottTopologySpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.BSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoreCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (CompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (LocallyCompactSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (PrespectralSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (TopologyByExample.CoherentSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (¬(TopologicalSpace.NoetherianSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(ZeroDimensionalSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (¬(Finite (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)))) ∧ (Countable (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (FirstCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (SecondCountableTopology (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) ∧ (BaireSpace (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine))) := ⟨fact1692, fact1693, fact1694, fact1695, fact1696, fact1697, fact1698, fact1699, fact1700, fact1701, fact1702, fact1703, fact1704, fact1705, fact1706, fact1707, fact1708, fact1709, fact1710, fact1711, fact1712, fact1713, fact1714⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1098 : Core.studyRow (TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)) = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  Core.mk_realises 7929841 (dec_true fact1692) (dec_false fact1693) (dec_false fact1694) (dec_false fact1695) (dec_true fact1696) (dec_true fact1697) (dec_true fact1698) (dec_true fact1699) (dec_true fact1700) (dec_true fact1701) (dec_true fact1702) (dec_true fact1703) (dec_true fact1704) (dec_true fact1705) (dec_true fact1706) (dec_true fact1707) (dec_false fact1708) (dec_false fact1709) (dec_false fact1710) (dec_true fact1711) (dec_true fact1712) (dec_true fact1713) (dec_true fact1714)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1098 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (7929841 : Nat).testBit i.val) :=
  ⟨(TopologyByExample.OpenExtension (TopologyByExample.KhalimskyLine)), inferInstance, fact1715, realises1098⟩
-- 10000000000100000000001: sum(closed-extension(sum(long-circle, product(line-two-origins, nat-upper-alexandrov))), duplicate-countable-branch-space)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem witness1197 : (TopologyByExample.TDSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(T1Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.KCSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(T2Space ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.DSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.WellFilteredSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.SoberSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(AlexandrovDiscrete ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.ScottTopologySpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.BSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (TopologyByExample.CoreCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) ∧ (¬(CompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(LocallyCompactSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(PrespectralSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologyByExample.CoherentSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(TopologicalSpace.NoetherianSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(ZeroDimensionalSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Finite ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(Countable ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(FirstCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (¬(SecondCountableTopology ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)))) ∧ (BaireSpace ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point))) := ⟨fact1716, fact1717, fact1718, fact1719, fact1720, fact1721, fact1722, fact1723, fact1724, fact1725, fact1726, fact1727, fact1728, fact1729, fact1730, fact1731, fact1732, fact1733, fact1734, fact1735, fact1736, fact1737, fact1738⟩
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem realises1197 : Core.studyRow ((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)) = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  Core.mk_realises 4196353 (dec_true fact1716) (dec_false fact1717) (dec_false fact1718) (dec_false fact1719) (dec_false fact1720) (dec_false fact1721) (dec_false fact1722) (dec_false fact1723) (dec_false fact1724) (dec_false fact1725) (dec_false fact1726) (dec_true fact1727) (dec_false fact1728) (dec_false fact1729) (dec_false fact1730) (dec_false fact1731) (dec_false fact1732) (dec_false fact1733) (dec_false fact1734) (dec_false fact1735) (dec_false fact1736) (dec_false fact1737) (dec_true fact1738)
set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
theorem existsRow1197 : ∃ X : Type, ∃ t : TopologicalSpace X, @Core.ambient X t ∧ @Core.studyRow X t = (fun i ↦ (4196353 : Nat).testBit i.val) :=
  ⟨((TopologyByExample.ClosedExtension ((OnePoint TopologyByExample.OpenLongRay) ⊕ ((TopologyByExample.LineWithOrigins Bool) × (TopologyByExample.NatUpperSpace)))) ⊕ (TopologyByExample.AlexandroffDuplicate TopologyByExample.CountableCoreExample.Point)), inferInstance, fact1739, realises1197⟩
end TopologyByExample.Slices.NonHausdorffDomainTheory.Witnesses
